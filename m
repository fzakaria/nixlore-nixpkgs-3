From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/83] python.pkgs.wxPython: split GTK2 and GTK3 versions
Date: Thu, 12 Apr 2018 15:55:34 +0000
Message-ID: <38858.patch.37cd42e03604@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/37cd42e0360401dc0df01793edf60651ebf5b73d
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7868f7d7ff06..b3043138fe5d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15092,10 +15092,17 @@ EOF
     };
   };
 
-  wxPython = self.wxPython30;
+  wxPython = self.wxPython_gtk3;
+  wxPython_gtk2 = self.wxPython30_gtk2;
+  wxPython_gtk3 = self.wxPython30_gtk3;
+  wxPython30 = self.wxPython30_gtk3;
 
-  wxPython30 = callPackage ../development/python-modules/wxPython/3.0.nix {
-    wxGTK = pkgs.wxGTK30;
+  wxPython30_gtk3 = callPackage ../development/python-modules/wxPython/3.0.nix {
+    wxGTK = pkgs.wxGTK30_3;
+  };
+
+  wxPython30_gtk2 = self.wxPython30_gtk3.override {
+    wxGTK = pkgs.wxGTK30_2;
   };
 
   xcaplib = buildPythonPackage rec {
