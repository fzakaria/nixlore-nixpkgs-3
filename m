From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xdis: 4.0.1 -> 4.0.3
Date: Wed, 21 Aug 2019 17:19:10 +0000
Message-ID: <67133.rc316303340@nixpkgs.nixlore.dev>
In-Reply-To: <67133.rc316144521@nixpkgs.nixlore.dev>
References: <67133@nixpkgs.nixlore.dev> <67133.rc316144521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67133#discussion_r316303340
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdis/default.nix b/pkgs/development/python-modules/xdis/default.nix
> @@ -1,28 +1,35 @@
> [...]
> +  ];
> +
>    checkInputs = [ pytest ];
>    propagatedBuildInputs = [ six click ];
>  
>    checkPhase = ''
> -    make check
> +    pytest

In such situations, I think the preferred usage is to fetch the source directly from github, which includes tests:

```patch
diff --git a/pkgs/development/python-modules/xdis/default.nix b/pkgs/development/python-modules/xdis/default.nix
index ea6f01d1a6d..4657940cbf2 100644
--- a/pkgs/development/python-modules/xdis/default.nix
+++ b/pkgs/development/python-modules/xdis/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, fetchpatch
+{ lib, buildPythonPackage, fetchFromGitHub, fetchpatch
 , click
 , pytest
 , six
@@ -8,9 +8,11 @@ buildPythonPackage rec {
   pname = "xdis";
   version = "4.0.3";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "09fsvvh2alnbs3gv9pkx9ch4x4p0i156518hn9kg908gizgzblk0";
+  src = fetchFromGitHub {
+    owner = "rocky";
+    repo = "python-xdis";
+    rev = "${version}";
+    sha256 = "1h4j8hincf49zyd0rvn4bh0ypj8836y8vz3d496ycb9gjzkr6044";
   };
 
   patches = [
@@ -26,7 +28,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ six click ];
 
   checkPhase = ''
-    pytest
+    make check
   '';
 
   meta = with lib; {
```
