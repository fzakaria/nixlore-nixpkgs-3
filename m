From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: Splitting up patches to be more granular.
Date: Tue, 07 Mar 2017 10:55:39 +0000
Message-ID: <23589.patch.b7427945202d@nixpkgs.nixlore.dev>
In-Reply-To: <23589@nixpkgs.nixlore.dev>
References: <23589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23589/commits/b7427945202ddfee53ff9aae8bdcdf95a6e9805b
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/git/default.nix                   |  4 ++--
 .../git-and-tools/git/ssh-path-gui.patch            | 13 +++++++++++++
 .../git-and-tools/git/ssh-path.patch                | 13 -------------
 3 files changed, 15 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/applications/version-management/git-and-tools/git/ssh-path-gui.patch

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index af5fc8a8be46..49c04767ef2b 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -26,12 +26,12 @@ stdenv.mkDerivation {
   hardeningDisable = [ "format" ];
 
   patches = [
-    ./docbook2texi.patch
     ./symlinks-in-bin.patch
     ./git-sh-i18n.patch
     ./ssh-path.patch
     ./ssl-cert-file.patch
-  ];
+  ] ++ stdenv.lib.optionals withManual [ ./docbook2texi.patch ]
+    ++ stdenv.lib.optionals guiSupport [ ./ssh-path-gui.patch ];
 
   postPatch = ''
     for x in connect.c git-gui/lib/remote_add.tcl ; do
diff --git a/pkgs/applications/version-management/git-and-tools/git/ssh-path-gui.patch b/pkgs/applications/version-management/git-and-tools/git/ssh-path-gui.patch
new file mode 100644
index 000000000000..f684d8389dee
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/git/ssh-path-gui.patch
@@ -0,0 +1,13 @@
+diff --git a/git-gui/lib/remote_add.tcl b/git-gui/lib/remote_add.tcl
+index 50029d0..17b9594 100644
+--- a/git-gui/lib/remote_add.tcl
++++ b/git-gui/lib/remote_add.tcl
+@@ -139,7 +139,7 @@ method _add {} {
+ 		# Parse the location
+ 		if { [regexp {(?:git\+)?ssh://([^/]+)(/.+)} $location xx host path]
+ 		     || [regexp {([^:][^:]+):(.+)} $location xx host path]} {
+-			set ssh ssh
++			set ssh @ssh@
+ 			if {[info exists env(GIT_SSH)]} {
+ 				set ssh $env(GIT_SSH)
+ 			}
diff --git a/pkgs/applications/version-management/git-and-tools/git/ssh-path.patch b/pkgs/applications/version-management/git-and-tools/git/ssh-path.patch
index 26db3d810823..8846422478b1 100644
--- a/pkgs/applications/version-management/git-and-tools/git/ssh-path.patch
+++ b/pkgs/applications/version-management/git-and-tools/git/ssh-path.patch
@@ -11,16 +11,3 @@ index fd7ffe1..20cd992 100644
  
  				ssh_dup = xstrdup(ssh);
  				base = basename(ssh_dup);
-diff --git a/git-gui/lib/remote_add.tcl b/git-gui/lib/remote_add.tcl
-index 50029d0..17b9594 100644
---- a/git-gui/lib/remote_add.tcl
-+++ b/git-gui/lib/remote_add.tcl
-@@ -139,7 +139,7 @@ method _add {} {
- 		# Parse the location
- 		if { [regexp {(?:git\+)?ssh://([^/]+)(/.+)} $location xx host path]
- 		     || [regexp {([^:][^:]+):(.+)} $location xx host path]} {
--			set ssh ssh
-+			set ssh @ssh@
- 			if {[info exists env(GIT_SSH)]} {
- 				set ssh $env(GIT_SSH)
- 			}
