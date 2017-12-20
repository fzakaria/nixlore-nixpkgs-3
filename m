From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 02:49:53 +0000
Message-ID: <32866.rc157927275@nixpkgs.nixlore.dev>
In-Reply-To: <32866.patch.866c511a0afb@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev> <32866.patch.866c511a0afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#discussion_r157927275
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/orca/default.nix b/pkgs/applications/misc/orca/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +#pkgs.python3Packages.buildPythonPackage rec {
> +stdenv.mkDerivation rec {
> +  name = "orca-${version}";
> +  version = "3.26.0";
> +  # Tags in git are in the form of "ORCA_3_27_3"
> +  gittag = concatStrings [ "ORCA_" (stringAsChars (x: if x == "." then "_" else x) version) ];
> +
> +  src = fetchFromGitHub {

The GNOME mirror is preferred for GNOME packages:

```diff
--- a/pkgs/applications/misc/orca/default.nix
+++ b/pkgs/applications/misc/orca/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, pkgconfig, fetchFromGitHub, pkgs
+{ stdenv, lib, pkgconfig, fetchurl, pkgs
 , autoreconfHook, wrapGAppsHook
 , intltool, yelp-tools, itstool, libxmlxx3
 , python, pygobject3, gtk3
@@ -14,17 +14,15 @@
 
 with lib;
 #pkgs.python3Packages.buildPythonPackage rec {
-stdenv.mkDerivation rec {
-  name = "orca-${version}";
+let
   version = "3.26.0";
-  # Tags in git are in the form of "ORCA_3_27_3"
-  gittag = concatStrings [ "ORCA_" (stringAsChars (x: if x == "." then "_" else x) version) ];
+  majorVersion = builtins.concatStringsSep "." (take 2 (splitString "." version));
+in stdenv.mkDerivation rec {
+  name = "orca-${version}";
 
-  src = fetchFromGitHub {
-    owner = "GNOME";
-    repo = "orca";
-    rev = gittag;
-    sha256 = "0xpg7zgkp0kvcfpsfclrm3ssz4ryryfvk7vzbg8d18bdgw0zdw3b";
+  src = fetchurl {
+    url = "mirror://gnome/sources/orca/${majorVersion}/${name}.tar.xz";
+    sha256 = "0xk5k9cbswymma60nrfj00dl97wypx59c107fb1hwi75gm0i07a7";
   };
 
   # doCheck = true;
```
