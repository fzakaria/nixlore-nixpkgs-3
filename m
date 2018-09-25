From: "Aneesh Agrawal" <aneeshusa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ssh: Disable DSA host keys in client
Date: Tue, 25 Sep 2018 09:04:32 +0000
Message-ID: <47312.patch.0e482f28dcb3@nixpkgs.nixlore.dev>
In-Reply-To: <47312@nixpkgs.nixlore.dev>
References: <47312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47312/commits/0e482f28dcb3f4686724e2c2fd8301464f351647
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1903.xml    | 35 +++++++++++++
 nixos/modules/programs/ssh.nix                |  4 +-
 pkgs/tools/networking/openssh/default.nix     |  2 -
 .../fix-host-key-algorithms-plus.patch        | 52 -------------------
 4 files changed, 36 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/tools/networking/openssh/fix-host-key-algorithms-plus.patch

diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index 8c8237e6371e..75ddda33c36f 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -99,6 +99,41 @@
      </listitem>
     </itemizedlist>
    </listitem>
+
+   <listitem>
+    <para>
+     <emphasis role="strong">
+     The client configuration for OpenSSH
+     no longer enables support for DSA host keys.
+     Most OpenSSH servers, including NixOS,
+     will generate multiple SSH host keys using different algorithms,
+     so a host key with an accepted type should be available.
+     However, if only a DSA host key is available on a host,
+     this change could cause you to be unable to SSH to that host.
+     If you are affected, generate non-DSA host keys on that machine;
+     or, unfavorably, re-enable DSA support manually (see next paragraph).
+     Note that this only affects SSH host keys;
+     the client configuration still allows DSA public keys.
+     </emphasis>
+    </para>
+    <para>
+     DSA support was deprecated in
+     <link xlink:href="https://www.openssh.com/legacy.html">OpenSSH 7.0</link>,
+     and disabled by default (host and pub keys) for the OpenSSH server in
+     <link xlink:href="https://nixos.org/nixos/manual/release-notes.html#sec-release-18.03-incompatibilities">NixOS 18.03</link>,
+     due to it being too weak.
+    </para>
+    <para>
+     In the case of breakage, as this is a client-side change only,
+     you can fully override <literal>HostKeyAlgorithms</literal>
+     via the NixOS option <literal>services.openssh.extraConfig</literal>
+     or in your <literal>~/.ssh/config</literal>.
+     Alternatively, you can safely rollback the NixOS changes;
+     note that you need to rollback both the NixOS ssh client config changes
+     as well as the openssh package itself.
+     However, it is recommended that you instead upgrade to stronger host keys.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 
diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index cc398174e6ce..5a7aa34d5f5d 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -75,9 +75,7 @@ in
 
       hostKeyAlgorithms = mkOption {
         type = types.listOf types.str;
-        default = [
-          "+ssh-dss"
-        ];
+        default = [];
         example = [ "ssh-ed25519" "ssh-rsa" ];
         description = ''
           Specifies the host key algorithms that the client wants to use in order of preference.
diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index 04a77176682d..ba95ce22fe65 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -38,8 +38,6 @@ stdenv.mkDerivation rec {
   patches =
     [
       ./locale_archive.patch
-      ./fix-host-key-algorithms-plus.patch
-
       # See discussion in https://github.com/NixOS/nixpkgs/pull/16966
       ./dont_create_privsep_path.patch
     ]
diff --git a/pkgs/tools/networking/openssh/fix-host-key-algorithms-plus.patch b/pkgs/tools/networking/openssh/fix-host-key-algorithms-plus.patch
deleted file mode 100644
index 02846e9bdad2..000000000000
--- a/pkgs/tools/networking/openssh/fix-host-key-algorithms-plus.patch
+++ /dev/null
@@ -1,52 +0,0 @@
-Specifying "HostKeyAlgorithms +ssh-dds" does not work properly because
-setting any value for HostKeyAlgorithms causes the known host keys to
-be ignored for the purpose of determining the priority of algorithms.
-This was fixed upstream for HostKeyAlgorithms in sshd_config, but not
-in ssh_config. The fix is to apply order_hostkeyalgs() if the user
-specifies a HostKeyAlgorithms starting with "+".
-
-diff -ru -x '*~' openssh-7.2p2-orig/sshconnect2.c openssh-7.2p2/sshconnect2.c
---- openssh-7.2p2-orig/sshconnect2.c	2016-03-09 19:04:48.000000000 +0100
-+++ openssh-7.2p2/sshconnect2.c	2016-04-01 15:39:45.140945902 +0200
-@@ -100,7 +100,7 @@
- }
- 
- static char *
--order_hostkeyalgs(char *host, struct sockaddr *hostaddr, u_short port)
-+order_hostkeyalgs(char *host, struct sockaddr *hostaddr, u_short port, char *algs)
- {
- 	char *oavail, *avail, *first, *last, *alg, *hostname, *ret;
- 	size_t maxlen;
-@@ -116,7 +116,7 @@
- 	for (i = 0; i < options.num_system_hostfiles; i++)
- 		load_hostkeys(hostkeys, hostname, options.system_hostfiles[i]);
- 
--	oavail = avail = xstrdup(KEX_DEFAULT_PK_ALG);
-+	oavail = avail = xstrdup(algs);
- 	maxlen = strlen(avail) + 1;
- 	first = xmalloc(maxlen);
- 	last = xmalloc(maxlen);
-@@ -181,18 +181,21 @@
- 	myproposal[PROPOSAL_MAC_ALGS_CTOS] =
- 	    myproposal[PROPOSAL_MAC_ALGS_STOC] = options.macs;
- 	if (options.hostkeyalgorithms != NULL) {
-+		int append = options.hostkeyalgorithms[0] == '+';
- 		if (kex_assemble_names(KEX_DEFAULT_PK_ALG,
- 		    &options.hostkeyalgorithms) != 0)
- 			fatal("%s: kex_assemble_namelist", __func__);
- 		myproposal[PROPOSAL_SERVER_HOST_KEY_ALGS] =
--		    compat_pkalg_proposal(options.hostkeyalgorithms);
-+		    compat_pkalg_proposal(append
-+			? order_hostkeyalgs(host, hostaddr, port, options.hostkeyalgorithms)
-+			: options.hostkeyalgorithms);
- 	} else {
- 		/* Enforce default */
- 		options.hostkeyalgorithms = xstrdup(KEX_DEFAULT_PK_ALG);
- 		/* Prefer algorithms that we already have keys for */
- 		myproposal[PROPOSAL_SERVER_HOST_KEY_ALGS] =
- 		    compat_pkalg_proposal(
--		    order_hostkeyalgs(host, hostaddr, port));
-+		    order_hostkeyalgs(host, hostaddr, port, KEX_DEFAULT_PK_ALG));
- 	}
- 
- 	if (options.rekey_limit || options.rekey_interval)
