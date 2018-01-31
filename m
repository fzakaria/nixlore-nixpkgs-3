From: "Andrew Scott" <3648487+ayyjayess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sacad: expose compression option
Date: Wed, 31 Jan 2018 15:04:15 +0000
Message-ID: <34458.patch.f900bde9bacd@nixpkgs.nixlore.dev>
In-Reply-To: <34458@nixpkgs.nixlore.dev>
References: <34458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34458/commits/f900bde9bacd65aea2244506a8c29ceaaea2099c
X-GitHub-Login: ayyess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/sacad/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/sacad/default.nix b/pkgs/tools/misc/sacad/default.nix
index 726ff282950f..5fb6fc0013ca 100644
--- a/pkgs/tools/misc/sacad/default.nix
+++ b/pkgs/tools/misc/sacad/default.nix
@@ -1,4 +1,7 @@
-{ stdenv, python3, jpegoptim, optipng }:
+{ stdenv, python3, enableCompression ? true, jpegoptim, optipng }:
+
+assert enableCompression -> jpegoptim != null && optipng != null;
+
 with python3.pkgs;
 let
   inherit (python3.pkgs) buildPythonApplication fetchPypi;
@@ -22,9 +25,8 @@ buildPythonApplication rec {
     pillow
     tqdm
     web_cache
-    jpegoptim
-    optipng
-  ];
+  ]
+  ++ stdenv.lib.optional enableCompression [ jpegoptim optipng ];
 
   doCheck = false;
 
