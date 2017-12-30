From: "Andrew R. M" <nixy@nixy.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arc-kde-theme: init 2017-11-09
Date: Sat, 30 Dec 2017 17:24:23 +0000
Message-ID: <33208.patch.03ae8444842c@nixpkgs.nixlore.dev>
In-Reply-To: <33208@nixpkgs.nixlore.dev>
References: <33208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33208/commits/03ae8444842c0ce470c844b308ea97bf633ee605
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/arc-kde/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/misc/themes/arc-kde/default.nix

diff --git a/pkgs/misc/themes/arc-kde/default.nix b/pkgs/misc/themes/arc-kde/default.nix
new file mode 100644
index 000000000000..42ff954a46ba
--- /dev/null
+++ b/pkgs/misc/themes/arc-kde/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "arc-kde-theme-${version}";
+  version = "2017-11-09";
+
+  src = fetchFromGitHub {
+    owner = "PapirusDevelopmentTeam";
+    repo = "arc-kde";
+    rev = "a0abe6fc5ebf74f9ae88b8a2035957cc16f706f5";
+    sha256 = "1p6f4ny97096nb054lrgyjwikmvg0qlbcnsjag7m5dfbclfnvzkg";
+  };
+
+  makeFlags = ["PREFIX=$(out)" ];
+
+  # Make this a fixed-output derivation
+  outputHashMode = "recursive";
+  outputHashAlgo = "sha256";
+  ouputHash = "2c2def57092a399aa1c450699cbb8639f47d751157b18db17";
+
+  meta = {
+    description = "A port of the arc theme for Plasma";
+    homepage = https://git.io/arc-kde;
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = [ stdenv.lib.maintainers.nixy ];
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f250a834d3f..b8b7121957b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -667,6 +667,8 @@ with pkgs;
 
   arc-theme = callPackage ../misc/themes/arc { };
 
+  arc-kde-theme = callPackage ../misc/themes/arc-kde { };
+
   adapta-gtk-theme = callPackage ../misc/themes/adapta { };
 
   aria2 = callPackage ../tools/networking/aria2 {
