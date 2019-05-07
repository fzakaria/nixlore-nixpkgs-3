From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doge: init at 3.5.0
Date: Tue, 07 May 2019 13:16:58 +0000
Message-ID: <61065.c490075018@nixpkgs.nixlore.dev>
In-Reply-To: <61065@nixpkgs.nixlore.dev>
References: <61065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61065#issuecomment-490075018
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the following diff this package works perfectly fine:
```diff
diff --git a/pkgs/misc/doge/default.nix b/pkgs/misc/doge/default.nix
index 0d34d147285..35ec792ae11 100644
--- a/pkgs/misc/doge/default.nix
+++ b/pkgs/misc/doge/default.nix
@@ -1,22 +1,15 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, python3Packages
-}:
+{ stdenv, python3Packages }:
 
-with python3Packages;
-buildPythonPackage rec {
+python3Packages.buildPythonPackage rec {
   pname = "doge";
   version = "3.5.0";
 
-  src = fetchPypi {
+  src = python3Packages.fetchPypi {
     inherit pname version;
     sha256 = "0lwdl06lbpnaqqjk8ap9dsags3bzma30z17v0zc7spng1gz8m6xj";
   };
 
-  doCheck = true;
-
-  meta = with lib; {
+  meta = with stdenv.lib; {
     homepage = https://github.com/thiderman/doge;
     description = "wow very terminal doge";
     license = licenses.mit;
```
