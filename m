From: "Andrew Miloradovsky" <miloradovsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mawled: init at 20170517
Date: Wed, 17 May 2017 14:40:10 +0000
Message-ID: <25858.patch.fec4e872b9b7@nixpkgs.nixlore.dev>
In-Reply-To: <25858@nixpkgs.nixlore.dev>
References: <25858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25858/commits/fec4e872b9b7a11cdf73d8a4e7c183471d12321b
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A minimalist window manager written in Dale.
Mawled is a basic X11 tiling window manager,
inspired by XMonad, though with fewer features.
---
 .../window-managers/mawled/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/window-managers/mawled/default.nix

diff --git a/pkgs/applications/window-managers/mawled/default.nix b/pkgs/applications/window-managers/mawled/default.nix
new file mode 100644
index 000000000000..5f8f2f2f89d9
--- /dev/null
+++ b/pkgs/applications/window-managers/mawled/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub, dale, libX11 }:
+
+let version = "20170517";
+
+in stdenv.mkDerivation {
+  name = "mawled-${version}";
+
+  src = fetchFromGitHub {
+    owner = "tomhrr";
+    repo = "mawled";
+    rev = "d8e9714cf1d4b739ceeb4ed16b8adf1dccc12484";
+    sha256 = "0py00lgw0cj9c9lvxqc0852g7mvhz2gjp4x0dybwyfcb8kj5nc0w";
+  };
+
+  buildInputs = [ dale libX11 ];
+
+  postPatch = ''
+    substituteInPlace ./Makefile --replace /usr/local $out
+  '';
+
+  hardeningDisable = "bindnow";  # Dale utilizes RTLD_LAZY dlopen flag
+
+  meta = with stdenv.lib; {
+    description = "A minimalist window manager written in Dale";
+    longDescription = ''
+      Mawled is a basic X11 tiling window manager,
+      inspired by XMonad, though with fewer features.
+    '';
+    homepage = "https://github.com/tomhrr/mawled";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ amiloradovsky ];
+    platforms = with platforms; [ "i686-linux" "x86_64-linux" ];
+    # The Dale port is currently present only on these platforms
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5177932fda6..a0393fb66519 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1012,6 +1012,8 @@ with pkgs;
 
   masscan = callPackage ../tools/security/masscan { };
 
+  mawled = callPackage ../applications/window-managers/mawled { };
+
   meson = callPackage ../development/tools/build-managers/meson { };
 
   metricbeat = callPackage ../misc/logging/metricbeat { };
