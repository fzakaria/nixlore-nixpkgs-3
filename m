From: =?utf-8?q?Th=C3=A9ophane_Hufschmitt?= <theophane.hufschmitt@polytechnique.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Added meta
Date: Wed, 12 Aug 2015 03:04:41 +0000
Message-ID: <9211.patch.bc2550d3140b@nixpkgs.nixlore.dev>
In-Reply-To: <9211@nixpkgs.nixlore.dev>
References: <9211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9211/commits/bc2550d3140b0733bc3e58525de60ca292067a01
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 410da8289bf2..a33b8ef6be0d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16746,6 +16746,12 @@ let
 
     # no tests in tarball
     doCheck = false;
+
+    meta = {
+      description = "Python library to download YouTube content and retrieve metadata";
+      homepage = "https://github.com/mps-youtube/pafy";
+      licence = licences.lgpl3;
+    };
   };
 
   mps-youtube = buildPythonPackage rec {
@@ -16759,6 +16765,12 @@ let
     };
 
     propagatedBuildInputs = [ self.pafy pkgs.mpv ];
+
+    meta = {
+      description = "Terminal based YouTube player and downloader";
+      homepage = "https://github.com/mps-youtube/mps-youtube";
+      licence = licences.gpl3;
+    };
   };
 
   poezio = buildPythonPackage rec {
