From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sudo: Fix build and nondeterminism with rundir and vardir.
Date: Tue, 24 Jun 2014 23:01:26 +0000
Message-ID: <3075.patch.c23f8fa9317c@nixpkgs.nixlore.dev>
In-Reply-To: <3075@nixpkgs.nixlore.dev>
References: <3075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3075/commits/c23f8fa9317cf34ff3ad5c526dfe0a22692511eb
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sudo/default.nix      |  7 +++++++
 pkgs/tools/security/sudo/sudo-mkdir.patch | 12 ++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/tools/security/sudo/sudo-mkdir.patch

diff --git a/pkgs/tools/security/sudo/default.nix b/pkgs/tools/security/sudo/default.nix
index b4c2d7f1c1fa..1e8836406496 100644
--- a/pkgs/tools/security/sudo/default.nix
+++ b/pkgs/tools/security/sudo/default.nix
@@ -11,6 +11,13 @@ stdenv.mkDerivation rec {
     sha256 = "002l6h27pnhb77b65frhazbhknsxvrsnkpi43j7i0qw1lrgi7nkf";
   };
 
+  patches = [ ./sudo-mkdir.patch ];
+
+  configureFlags = [
+    "--with-rundir=/var/run/sudo"
+    "--with-vardir=/var/db/sudo"
+  ];
+
   postConfigure = ''
     cat >> pathnames.h <<EOF
     #undef  _PATH_SUDO_LOGFILE
diff --git a/pkgs/tools/security/sudo/sudo-mkdir.patch b/pkgs/tools/security/sudo/sudo-mkdir.patch
new file mode 100644
index 000000000000..f8597dae9ecc
--- /dev/null
+++ b/pkgs/tools/security/sudo/sudo-mkdir.patch
@@ -0,0 +1,12 @@
+diff -urN sudo-1.8.10p3.old/plugins/sudoers/Makefile.in sudo-1.8.10p3/plugins/sudoers/Makefile.in
+--- sudo-1.8.10p3.old/plugins/sudoers/Makefile.in	2014-06-22 09:52:22.927066257 +0200
++++ sudo-1.8.10p3/plugins/sudoers/Makefile.in	2014-06-22 09:55:03.951073442 +0200
+@@ -291,8 +291,6 @@
+ 	    $(DESTDIR)$(sudoersdir) $(DESTDIR)$(docdir) \
+ 	    `echo $(DESTDIR)$(rundir)|sed 's,/[^/]*$$,,'` \
+ 	    `echo $(DESTDIR)$(vardir)|sed 's,/[^/]*$$,,'`
+-	$(INSTALL) -d -O $(install_uid) -G $(install_gid) -m 0711 $(DESTDIR)$(rundir)
+-	$(INSTALL) -d -O $(install_uid) -G $(install_gid) -m 0711 $(DESTDIR)$(vardir)
+ 
+ install-binaries: visudo sudoreplay install-dirs
+ 	$(INSTALL) -b~ -O $(install_uid) -G $(install_gid) -m 0755 sudoreplay $(DESTDIR)$(replaydir)/sudoreplay
