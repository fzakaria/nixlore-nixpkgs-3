From: =?utf-8?q?Bastian_K=C3=B6cher?= <git@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dell-bios-fan-control: Init
Date: Sat, 08 Sep 2018 20:15:59 +0000
Message-ID: <46390.patch.e75124945f0d@nixpkgs.nixlore.dev>
In-Reply-To: <46390@nixpkgs.nixlore.dev>
References: <46390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46390/commits/e75124945f0dcb93472ef96a389e71194cca59dc
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This tool can be used to disable/enable the bios fan control of Dell
laptops.
---
 .../system/dell-bios-fan-control/default.nix  | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/system/dell-bios-fan-control/default.nix

diff --git a/pkgs/tools/system/dell-bios-fan-control/default.nix b/pkgs/tools/system/dell-bios-fan-control/default.nix
new file mode 100644
index 000000000000..c7a1209a69f1
--- /dev/null
+++ b/pkgs/tools/system/dell-bios-fan-control/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "dell-bios-fan-control-${version}";
+  version = "2018-05-21";
+
+  src = fetchFromGitHub {
+    owner = "TomFreudenberg";
+    repo = "dell-bios-fan-control";
+    rev = "a2c81a2918b15b97bdb1c6bf41233e4c2786d416";
+    sha256 = "1d1cc4j6cz900mcf55kqfywzddv809yp0lsfwg8j890bv1s7riwa";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+   
+    cp dell-bios-fan-control $out/bin/
+  '';
+
+  meta = {
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = with stdenv.lib.maintainers; [ bkchr ];
+    platforms = stdenv.lib.platforms.linux;
+    description = "A user space utility to set control of fans by bios on some Dell laptops";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e808b70fb41e..7fea38867013 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22205,6 +22205,8 @@ with pkgs;
 
   thinkfan = callPackage ../tools/system/thinkfan { };
 
+  dell-bios-fan-control = callPackage ../tools/system/dell-bios-fan-control { };
+
   tup = callPackage ../development/tools/build-managers/tup { };
 
   trufflehog = callPackage ../tools/security/trufflehog { };
