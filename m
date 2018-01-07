From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] microcodeIntelDebian: init at 3.20171215.1
Date: Sun, 07 Jan 2018 11:07:37 +0000
Message-ID: <33563.patch.7392c35baa88@nixpkgs.nixlore.dev>
In-Reply-To: <33563@nixpkgs.nixlore.dev>
References: <33563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33563/commits/7392c35baa884bca115bb89f1d8906e19dc65ef3
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package provides the intel microcode updates from debian.
---
 .../linux/microcode/intel_debian.nix          | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/os-specific/linux/microcode/intel_debian.nix

diff --git a/pkgs/os-specific/linux/microcode/intel_debian.nix b/pkgs/os-specific/linux/microcode/intel_debian.nix
new file mode 100644
index 000000000000..769c465b86c3
--- /dev/null
+++ b/pkgs/os-specific/linux/microcode/intel_debian.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, iucode_tool }:
+let
+  version = "3.20171215.1";
+in
+stdenv.mkDerivation {
+  name = "micorcode-intel-debian-${version}";
+
+  nativeBuildInputs = [ iucode_tool ];
+
+  src = fetchurl {
+    url = "http://http.debian.net/debian/pool/non-free/i/intel-microcode/intel-microcode_${version}.tar.xz";
+    sha256 = "0kgs3wk1xlcmpav106jwz9wi0z2p57i7fi104f3nlifwlv0fza7c";
+  };
+
+  installPhase = ''
+    mkdir -p $out
+    ${iucode_tool}/bin/iucode_tool -l --write-earlyfw="$out/intel-ucode.img" intel-microcode.bin intel-microcode.bin intel-microcode-64.bin
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://www.intel.com/;
+    description = "Microcode for Intel processors (with debian supplementary files)";
+    license = licenses.unfreeRedistributableFirmware;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index abd9badb8f95..c805991f67c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12402,6 +12402,7 @@ with pkgs;
   microcodeAmd = callPackage ../os-specific/linux/microcode/amd.nix { };
 
   microcodeIntel = callPackage ../os-specific/linux/microcode/intel.nix { };
+  microcodeIntelDebian = callPackage ../os-specific/linux/microcode/intel_debian.nix { };
 
   inherit (callPackages ../os-specific/linux/apparmor { pythonPackages = python27Packages; swig = swig2; })
     libapparmor apparmor-pam apparmor-parser apparmor-profiles apparmor-utils;
