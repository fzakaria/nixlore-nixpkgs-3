From: "tbenst" <lensman@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] resnet: init at 2016-08-28
Date: Fri, 10 May 2019 21:21:51 +0000
Message-ID: <61253.patch.91f21c608b95@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253/commits/91f21c608b959b2f9deb41f29155cc9dd19a6431
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/machine-learning/resnet/default.nix | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/data/machine-learning/resnet/default.nix

diff --git a/pkgs/data/machine-learning/resnet/default.nix b/pkgs/data/machine-learning/resnet/default.nix
new file mode 100644
index 000000000000..4046963ff8f2
--- /dev/null
+++ b/pkgs/data/machine-learning/resnet/default.nix
@@ -0,0 +1,37 @@
+{ stdenvNoCC, fetchurl }:
+let
+  srcs = {
+    resnet50 = fetchurl {
+      url = "http://download.tensorflow.org/models/resnet_v1_50_2016_08_28.tar.gz";
+      sha256 = "0wqw22aj5pbrhhbb13nh8r26zkj3dkq1ajrhvx4gczly50jxr84i";
+    };
+    resnet101 = fetchurl {
+      url = "http://download.tensorflow.org/models/resnet_v1_101_2016_08_28.tar.gz";
+      sha256 = "068sl5x9z05j1wagfjwz3yrxnk1r8ikb8wrx931ckrsnbv7kz0ax";
+    };
+    resnet152 = fetchurl {
+      url = "http://download.tensorflow.org/models/resnet_v1_152_2016_08_28.tar.gz";
+      sha256 = "078qf8ajbs7y632fj6jlkfgqjbb53958f3nrnq6rqva8vad596y8";
+    };
+  };
+in
+  stdenvNoCC.mkDerivation rec {
+    pname = "resnet";
+    version = "2016-08-28";
+    buildCommand = ''
+      mkdir -p $out
+      ln -s "${srcs.resnet50}" "$out/${srcs.resnet50.name}"
+      ln -s "${srcs.resnet101}" "$out/${srcs.resnet101.name}"
+      ln -s "${srcs.resnet152}" "$out/${srcs.resnet152.name}"
+    '';
+    meta = with stdenvNoCC.lib; {
+      description = "Pretrained weights for ResNet";
+      longDescription = ''
+        Deep residual networks, or ResNets for short, provided the breakthrough idea of identity mappings in order to enable training of very deep convolutional neural networks on ImageNet. See: Deep Residual Learning for Image Recognition by Kaiming He, Xiangyu Zhang, Shaoqing Ren, and Jian Sun, Dec 2015.
+      '';
+      homepage = "https://github.com/tensorflow/models";
+      license = licenses.asl20;
+      platforms = platforms.all;
+      maintainers = with maintainers; [ tbenst ];
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 52cdce81aab7..01914f2e972b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14514,6 +14514,8 @@ in
 
   resolv_wrapper = callPackage ../development/libraries/resolv_wrapper { };
 
+  resnet = callPackage ../data/machine-learning/resnet { };
+
   rhino = callPackage ../development/libraries/java/rhino {
     javac = jdk;
     jvm = jre;
