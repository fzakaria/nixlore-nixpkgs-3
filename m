From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: cudatoolkit: add version 7.5
Date: Fri, 11 Sep 2015 13:36:40 +0000
Message-ID: <9797.patch.cec6ec6278f3@nixpkgs.nixlore.dev>
In-Reply-To: <9797@nixpkgs.nixlore.dev>
References: <9797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9797/commits/cec6ec6278f3cce13b8ed507c288eb7816519f76
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO: Fix nsight startup error:

 $ ./result/bin/nsight
 CompilerOracle: exclude java/lang/reflect/Array.newInstance
 java.lang.NoClassDefFoundError: Could not initialize class
 sun.util.calendar.ZoneInfoFile
         at sun.util.calendar.ZoneInfo.getTimeZone(ZoneInfo.java:663)
         at java.util.TimeZone.getTimeZone(TimeZone.java:560)
         at java.util.TimeZone.setDefaultZone(TimeZone.java:657)
         at java.util.TimeZone.getDefaultRef(TimeZone.java:624)
         at java.util.Date.normalize(Date.java:1193)
         at java.util.Date.toString(Date.java:1027)
         at org.eclipse.equinox.launcher.Main.log(Main.java:2423)
         at org.eclipse.equinox.launcher.Main.run(Main.java:1476)
         at org.eclipse.equinox.launcher.Main.main(Main.java:1438)
---
 pkgs/development/compilers/cudatoolkit/7.5.nix | 7 +++++++
 pkgs/top-level/all-packages.nix                | 4 ++++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/development/compilers/cudatoolkit/7.5.nix

diff --git a/pkgs/development/compilers/cudatoolkit/7.5.nix b/pkgs/development/compilers/cudatoolkit/7.5.nix
new file mode 100644
index 000000000000..9d2691fa6cb9
--- /dev/null
+++ b/pkgs/development/compilers/cudatoolkit/7.5.nix
@@ -0,0 +1,7 @@
+{ callPackage, ... } @ args:
+
+callPackage ./generic.nix (args // rec {
+  version = "7.5.18";
+  sha256 = "1i8rx7bc1v01v3lmcbi26hwyqkrqsdiinfmfz0ix6s9b3rngnpr4";
+  url = "http://developer.download.nvidia.com/compute/cuda/7.5/Prod/local_installers/cuda_7.5.18_linux.run";
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 10cd25995a25..88067e5734f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1217,6 +1217,10 @@ let
     inherit callPackage;
   };
 
+  cudatoolkit75 = import ../development/compilers/cudatoolkit/7.5.nix {
+    inherit callPackage;
+  };
+
   cudatoolkit = cudatoolkit7;
 
   curlFull = curl.override {
