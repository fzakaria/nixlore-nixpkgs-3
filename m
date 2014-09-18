From: "Dmitry V" <savraz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Added seturgent util
Date: Thu, 18 Sep 2014 12:19:06 +0000
Message-ID: <4141.patch.ee970184c88a@nixpkgs.nixlore.dev>
In-Reply-To: <4141@nixpkgs.nixlore.dev>
References: <4141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4141/commits/ee970184c88ad716da13a3461ccc60b2038ea28b
X-GitHub-Login: Eternity-Yarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/seturgent/default.nix | 25 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/os-specific/linux/seturgent/default.nix

diff --git a/pkgs/os-specific/linux/seturgent/default.nix b/pkgs/os-specific/linux/seturgent/default.nix
new file mode 100644
index 000000000000..d70c91431f3d
--- /dev/null
+++ b/pkgs/os-specific/linux/seturgent/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchurl, libX11, xproto, xdotool, pkgs }:
+
+stdenv.mkDerivation {
+  name = "seturgent";
+
+  src = fetchurl {
+    url = "https://github.com/hiltjo/seturgent/archive/master.zip";
+    sha256 = "c99d9164abd0e7fcb07d2f12dd4c32729f8dc16a4e197359ff09d7f448442990";
+  };
+
+  buildInputs = [
+    libX11 xproto pkgs.unzip
+  ];
+
+  installPhase = ''
+    mkdir -pv $out/bin
+    mv seturgent $out/bin
+  '';
+
+  meta = {
+      description = "Set an applications urgency hint (or not)";
+      homepage = https://github.com/hiltjo/seturgent;
+      license = stdenv.lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a798391ccd94..cd57aadc78c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3835,6 +3835,8 @@ let
     fftw = fftwSinglePrec;
   };
 
+  seturgent = callPackage ../os-specific/linux/seturgent { };
+
   supercollider_scel = supercollider.override { useSCEL = true; };
 
   sysPerl = callPackage ../development/interpreters/perl/sys-perl { };
