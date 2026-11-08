From: "Chen Pan" <pan0xc@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] resources: add patch for improved cgroup detection regex
Date: Sun, 08 Nov 2026 08:28:46 +0000
Message-ID: <584860.patch.b4dab8e62dc2@nixpkgs.nixlore.dev>
In-Reply-To: <584860@nixpkgs.nixlore.dev>
References: <584860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584860/commits/b4dab8e62dc2b4a53f5becdd7898bede8d9c7603
X-GitHub-Login: panc0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261108082846.Pw7yx7IxyExwvJuOu86dcuQqfxuA7V7EDusPP_5_2WY@z>

The upstream update cycle is a bit long, so this patch is temporarily added to make it work properly.

If the upstream accepts the MR https://gitlab.gnome.org/GNOME/Incubator/resources/-/merge_requests/719, this patch will no longer be needed.
---
 pkgs/by-name/re/resources/fix-cgroup-detection.patch | 8 ++++++++
 pkgs/by-name/re/resources/package.nix                | 4 ++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/by-name/re/resources/fix-cgroup-detection.patch

diff --git a/pkgs/by-name/re/resources/fix-cgroup-detection.patch b/pkgs/by-name/re/resources/fix-cgroup-detection.patch
new file mode 100644
index 000000000000..8f2552e2c800
--- /dev/null
+++ b/pkgs/by-name/re/resources/fix-cgroup-detection.patch
@@ -0,0 +1,8 @@
+diff --git a/lib/process_data/src/cgroup.rs b/lib/process_data/src/cgroup.rs
+--- a/lib/process_data/src/cgroup.rs
++++ b/lib/process_data/src/cgroup.rs
+@@ -1,5 +1,5 @@
+ static RE_CGROUP: Lazy<Regex> = lazy_regex!(
+-    r"(?U)/(?:app|background)\.slice/(?:app-|dbus-:)(?:(?P<launcher>[^-]+)-)?(?P<cgroup>[^-]+)(?:-[0-9]+|@[0-9]+)?\.(?:scope|service)"
++    r"(?U)/(?:app|background)\.slice/(?:[^/]+/)*(?:app-|dbus-:)(?:(?P<launcher>[^-]+)-)?(?P<cgroup>[^-]+)(?:-[0-9]+|@[0-9]+)?\.(?:scope|service)"
+ );
diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
index 1ed6c88a175c..791380b7a3ce 100644
--- a/pkgs/by-name/re/resources/package.nix
+++ b/pkgs/by-name/re/resources/package.nix
@@ -74,6 +74,10 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
+  patches = [
+    ./fix-cgroup-detection.patch
+  ];
+
   meta = {
     description = "Monitor your system resources and processes";
     homepage = "https://gitlab.gnome.org/GNOME/Incubator/resources";
