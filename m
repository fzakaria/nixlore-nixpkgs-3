From: "Andrew Scott" <3648487+ayyjayess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sacad, web_cache: explain disabled tests
Date: Wed, 31 Jan 2018 15:04:16 +0000
Message-ID: <34458.patch.6dbfec433ae4@nixpkgs.nixlore.dev>
In-Reply-To: <34458@nixpkgs.nixlore.dev>
References: <34458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34458/commits/6dbfec433ae443452c697f9630d1abdda40dcb81
X-GitHub-Login: ayyess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/web_cache/default.nix | 1 +
 pkgs/tools/misc/sacad/default.nix                     | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/web_cache/default.nix b/pkgs/development/python-modules/web_cache/default.nix
index 1d01cb9966b0..77bf0a2b8a08 100644
--- a/pkgs/development/python-modules/web_cache/default.nix
+++ b/pkgs/development/python-modules/web_cache/default.nix
@@ -12,6 +12,7 @@ buildPythonPackage rec {
     sha256 = "05mmxf5f312mi9g417zad20f8v76wjm36b0v75x96diffccaafp0";
   };
 
+  # ModuleNotFoundError: No module named 'tests'
   doCheck = false;
 
   meta = with stdenv.lib; {
diff --git a/pkgs/tools/misc/sacad/default.nix b/pkgs/tools/misc/sacad/default.nix
index 5fb6fc0013ca..d34d56511d41 100644
--- a/pkgs/tools/misc/sacad/default.nix
+++ b/pkgs/tools/misc/sacad/default.nix
@@ -28,6 +28,7 @@ buildPythonApplication rec {
   ]
   ++ stdenv.lib.optional enableCompression [ jpegoptim optipng ];
 
+  # ModuleNotFoundError: No module named 'tests'
   doCheck = false;
 
   meta = {
