From: "Chen Pan" <panc0x@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] resources: use fetchpatch for merged cgroup fix
Date: Sun, 08 Nov 2026 08:28:48 +0000
Message-ID: <584860.patch.b8247e3b34f2@nixpkgs.nixlore.dev>
In-Reply-To: <584860@nixpkgs.nixlore.dev>
References: <584860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584860/commits/b8247e3b34f2976564933e7191bb7cc8496ad654
X-GitHub-Login: panc0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resources/fix-cgroup-detection.patch | 8 --------
 pkgs/by-name/re/resources/package.nix                | 9 +++++++--
 2 files changed, 7 insertions(+), 10 deletions(-)
 delete mode 100644 pkgs/by-name/re/resources/fix-cgroup-detection.patch

diff --git a/pkgs/by-name/re/resources/fix-cgroup-detection.patch b/pkgs/by-name/re/resources/fix-cgroup-detection.patch
deleted file mode 100644
index 8f2552e2c800..000000000000
--- a/pkgs/by-name/re/resources/fix-cgroup-detection.patch
+++ /dev/null
@@ -1,8 +0,0 @@
-diff --git a/lib/process_data/src/cgroup.rs b/lib/process_data/src/cgroup.rs
---- a/lib/process_data/src/cgroup.rs
-+++ b/lib/process_data/src/cgroup.rs
-@@ -1,5 +1,5 @@
- static RE_CGROUP: Lazy<Regex> = lazy_regex!(
--    r"(?U)/(?:app|background)\.slice/(?:app-|dbus-:)(?:(?P<launcher>[^-]+)-)?(?P<cgroup>[^-]+)(?:-[0-9]+|@[0-9]+)?\.(?:scope|service)"
-+    r"(?U)/(?:app|background)\.slice/(?:[^/]+/)*(?:app-|dbus-:)(?:(?P<launcher>[^-]+)-)?(?P<cgroup>[^-]+)(?:-[0-9]+|@[0-9]+)?\.(?:scope|service)"
- );
diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
index 81bba487c044..a6ece8950b96 100644
--- a/pkgs/by-name/re/resources/package.nix
+++ b/pkgs/by-name/re/resources/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch,
   appstream-glib,
   autoAddDriverRunpath,
   cargo,
@@ -75,8 +76,12 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    # https://gitlab.gnome.org/GNOME/Incubator/resources/-/merge_requests/719
-    ./fix-cgroup-detection.patch
+    # Fix cgroup detection
+    # FIXME: remove in next release
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/Incubator/resources/-/commit/cd78ad44490dc5241135ebdd3625fcee8281930b.patch";
+      hash = "sha256-pTAjCHE4f0Res4ozDCBuq9sISmQFjk3WgILxhubfnGE=";
+    })
   ];
 
   meta = {
