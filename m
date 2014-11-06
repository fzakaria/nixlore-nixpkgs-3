From: =?utf-8?q?=E5=AE=8B=E6=96=87=E6=AD=A6?= <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] farstream: use python2 version of gst-python
Date: Thu, 06 Nov 2014 13:53:53 +0000
Message-ID: <4858.patch.be9b4a7cb579@nixpkgs.nixlore.dev>
In-Reply-To: <4858@nixpkgs.nixlore.dev>
References: <4858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4858/commits/be9b4a7cb5794fd1bc5e0b69dcc16ad21c327f95
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1f8aa6f59d2..078a03bf9aa4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5016,8 +5016,12 @@ let
 
   farstream = callPackage ../development/libraries/farstream {
     inherit (gst_all_1)
-      gstreamer gst-plugins-base gst-python gst-plugins-good gst-plugins-bad
+      gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad
       gst-libav;
+
+    gst-python = gst_all_1.gst-python.override {
+      inherit pythonPackages;
+    };
   };
 
   fcgi = callPackage ../development/libraries/fcgi { };
