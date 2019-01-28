From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slurp: init at 1.0
Date: Mon, 28 Jan 2019 14:53:52 +0000
Message-ID: <54812.patch.265e2f810391@nixpkgs.nixlore.dev>
In-Reply-To: <54812@nixpkgs.nixlore.dev>
References: <54812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54812/commits/265e2f81039193bfc0b98a0cce49c8cec143c1f4
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/slurp/default.nix | 33 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/graphics/slurp/default.nix

diff --git a/pkgs/tools/graphics/slurp/default.nix b/pkgs/tools/graphics/slurp/default.nix
new file mode 100644
index 000000000000..e5d23f509357
--- /dev/null
+++ b/pkgs/tools/graphics/slurp/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchFromGitHub, cairo, meson, ninja, wayland, pkgconfig, wayland-protocols }:
+
+stdenv.mkDerivation rec {
+  name = "slurp-${version}";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "emersion";
+    repo = "slurp";
+    rev = "v${version}";
+    sha256 = "03igv8r8n772xb0y7whhs1pa298l3d94jbnknaxpwp2n4fi04syb";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkgconfig
+  ];
+
+  buildInputs = [
+    cairo
+    wayland
+    wayland-protocols
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Select a region in a Wayland compositor";
+    homepage = https://github.com/emersion/slurp;
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ florianfranzen ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8709e4d90f24..e501d424fbf1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1638,6 +1638,8 @@ in
 
   simg2img = callPackage ../tools/filesystems/simg2img { };
 
+  slurp = callPackage ../tools/graphics/slurp { };
+
   snipes = callPackage ../games/snipes { };
 
   socklog = callPackage ../tools/system/socklog { };
