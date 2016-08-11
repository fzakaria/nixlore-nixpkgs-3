From: "Mikael Brockman" <mikael@brockman.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] opensmtpd: fix spool permissions/ownership
Date: Thu, 11 Aug 2016 19:32:57 +0000
Message-ID: <17670.patch.e896c1471ddf@nixpkgs.nixlore.dev>
In-Reply-To: <17670@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670/commits/e896c1471ddfc9e0b4af21e9f78073e70b0e040f
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The daemon refuses to start without these fixes to permissions
and ownership.
---
 nixos/modules/services/mail/opensmtpd.nix     | 2 ++
 pkgs/os-specific/linux/libselinux/default.nix | 7 +++++++
 2 files changed, 9 insertions(+)

diff --git a/nixos/modules/services/mail/opensmtpd.nix b/nixos/modules/services/mail/opensmtpd.nix
index e773cdedaea2..7bac4639a3be 100644
--- a/nixos/modules/services/mail/opensmtpd.nix
+++ b/nixos/modules/services/mail/opensmtpd.nix
@@ -109,6 +109,7 @@ in {
       after = [ "network.target" ];
       preStart = ''
         mkdir -p /var/spool/smtpd
+        chmod 711 /var/spool/smtpd
 
         mkdir -p /var/spool/smtpd/offline
         chown root.smtpq /var/spool/smtpd/offline
@@ -116,6 +117,7 @@ in {
 
         mkdir -p /var/spool/smtpd/purge
         chmod 700 /var/spool/smtpd/purge
+        chown smtpq /var/spool/smtpd/purge
       '';
       serviceConfig.ExecStart = "${opensmtpd}/sbin/smtpd -d -f ${conf} ${args}";
       environment.OPENSMTPD_PROC_PATH = "${procEnv}/libexec/opensmtpd";
diff --git a/pkgs/os-specific/linux/libselinux/default.nix b/pkgs/os-specific/linux/libselinux/default.nix
index 22ff351e45a6..bd01291e2419 100644
--- a/pkgs/os-specific/linux/libselinux/default.nix
+++ b/pkgs/os-specific/linux/libselinux/default.nix
@@ -23,6 +23,13 @@ stdenv.mkDerivation rec {
 
   postPatch = optionalString enablePython ''
     sed -i -e 's|\$(LIBDIR)/libsepol.a|${libsepol}/lib/libsepol.a|' src/Makefile
+
+    # Workaround for a change in Python import stuff in SWIG 3.0.8.
+    # This has been fixed in SELinux upstream (commit a9604c30) but
+    # it's not released.
+    substituteInPlace src/Makefile --replace \
+      site-packages/selinux/_selinux.so \
+      site-packages/_selinux.so
   '';
 
   preBuild = ''
