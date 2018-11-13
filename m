From: "Florian Jacob" <projects+git@florianjacob.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/murmur: expose murmurd-service cli wrapper
Date: Tue, 13 Nov 2018 22:30:32 +0000
Message-ID: <50333.patch.7a36c96b16c1@nixpkgs.nixlore.dev>
In-Reply-To: <50333@nixpkgs.nixlore.dev>
References: <50333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50333/commits/7a36c96b16c10dfe3ea1ec33dfe71ea36bd10bd3
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1809.xml   |  7 ++++++
 nixos/doc/manual/release-notes/rl-1903.xml   | 24 ++++++++++++++++----
 nixos/modules/services/networking/murmur.nix | 17 +++++++++++++-
 3 files changed, 43 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
index 8715a05f508b..c2849f9e9c49 100644
--- a/nixos/doc/manual/release-notes/rl-1809.xml
+++ b/nixos/doc/manual/release-notes/rl-1809.xml
@@ -809,6 +809,13 @@ inherit (pkgs.nixos {
      deprecated. Use <literal>networking.networkmanager.dns</literal> instead.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     <option>services.murmur</option> now exposes the <literal>murmurd-service</literal>
+     wrapping the executable with the config file,
+     mainly to allow to set the SuperUser password via <literal>sudo -u murmur murmurd-service -readsupw</literal>.
+    </para>
+   </listitem>
    <listitem>
     <para>
      The Kubernetes package has been bumped to major version 1.11. Please
diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index 9938f91f144f..cb4f24ff2113 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -207,11 +207,12 @@
    </listitem>
    <listitem>
     <para>
-     The <option>services.murmur</option> now logs to the systemd journal
+     <option>services.murmur</option> now logs to the systemd journal
      instead of <filename>/var/log/murmur/murmurd.log</filename>.
-     This is achieved by having systemd run the daemon in foreground
-     instead of letting it fork to the background.
-     Therefore, the <option>services.murmur.pidfile</option> is now deprecated.
+     This means that in addition to <literal>root</literal> and the <literal>murmur</literal> user,
+     all users in the <literal>journal</literal> group have access to the initial SuperUser password
+     as long as that is in the journal.
+     The SuperUser password can now be easily changed with <literal>sudo -u murmur murmurd-service -readsupw</literal>.
     </para>
    </listitem>
    <listitem>
@@ -248,6 +249,21 @@
      supports loading TrueCrypt volumes.
     </para>
    </listitem>
+   <listitem>
+    <para>
+      <option>services.murmur</option> now exposes <literal>murmurd-service</literal>
+      which wraps the daemon executable with the service config file.
+      This allows to change the SuperUser password with
+      <literal>sudo -u murmur murmurd-service -readsupw</literal>.
+    </para>
+   </listitem>
+   <listitem>
+    <para>
+     To be able to log the output of <option>services.murmur></option> to the journal,
+     the systemd service now runs the daemon in foreground instead of letting it fork to the background.
+     Therefore, the <option>services.murmur.pidfile</option> is now deprecated.
+    </para>
+   </listitem>
    <listitem>
     <para>
       The Kubernetes DNS addons, kube-dns, has been replaced with CoreDNS.
diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index 693189493045..908ce810d0d8 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -44,6 +44,17 @@ let
 
     ${cfg.extraConfig}
   '';
+
+  cli-wrapper = pkgs.stdenv.mkDerivation {
+    name = "murmurd-cli-wrapper";
+    buildInputs = [ pkgs.makeWrapper ];
+    buildCommand = ''
+      mkdir -p $out/bin
+      makeWrapper ${pkgs.murmur}/bin/murmurd "$out/bin/murmurd-service" \
+        --add-flags "-ini ${configFile}" \
+    '';
+  };
+
 in
 {
   options = {
@@ -245,6 +256,10 @@ in
       the file is not required anymore.
     '';
 
+    # expose the wrapper, mainly to allow the user to call $ murmurd-service -supw <password>
+    # on the very first run, a random SuperUser password is set and written to journal.
+    environment.systemPackages = [ cli-wrapper ];
+
     users.users.murmur = {
       description     = "Murmur Service user";
       home            = "/var/lib/murmur";
@@ -262,7 +277,7 @@ in
         RuntimeDirectory = "murmur";
         Restart   = "always";
         User      = "murmur";
-        ExecStart = "${pkgs.murmur}/bin/murmurd -ini ${configFile} -fg";
+        ExecStart = "${cli-wrapper}/bin/murmurd-service -fg";
         PermissionsStartOnly = true;
       };
     };
