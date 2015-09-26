From: "michael bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bonnie++: init at 1.03e
Date: Sat, 26 Sep 2015 06:10:56 +0000
Message-ID: <10070.patch.ac7acc8a1d46@nixpkgs.nixlore.dev>
In-Reply-To: <10070@nixpkgs.nixlore.dev>
References: <10070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10070/commits/ac7acc8a1d4688222b615d7d18cc617213ca650f
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/bonnie/default.nix | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/tools/filesystems/bonnie/default.nix

diff --git a/pkgs/tools/filesystems/bonnie/default.nix b/pkgs/tools/filesystems/bonnie/default.nix
new file mode 100644
index 000000000000..12a46c488e02
--- /dev/null
+++ b/pkgs/tools/filesystems/bonnie/default.nix
@@ -0,0 +1,16 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation {
+  name = "bonnie++-1.03e";
+  src = fetchurl {
+    url = http://www.coker.com.au/bonnie++/bonnie++-1.03e.tgz;
+    sha256 = "1jz2l8dz08c7vxvchigisv5a293yz95bw1k81dv6bgrlcq8ncf6b";
+  };
+  enableParallelBuilding = true;
+  meta = {
+    homepage = "http://www.coker.com.au/bonnie++/";
+    description = "A benchmark suite that is aimed at performing a number of simple tests of hard drive and file system performance";
+    license = stdenv.lib.licenses.gpl2;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd04e23e6ad4..421866b476d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -493,6 +493,8 @@ let
 
   aefs = callPackage ../tools/filesystems/aefs { };
 
+  bonnie = callPackage ../tools/filesystems/bonnie { };
+
   aegisub = callPackage ../applications/video/aegisub {
     wxGTK = wxGTK30;
     spellcheckSupport = config.aegisub.spellcheckSupport or true;
