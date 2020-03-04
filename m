From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.0.3 -> 3.0.4
Date: Wed, 04 Mar 2020 04:07:04 +0000
Message-ID: <81537.rc387439071@nixpkgs.nixlore.dev>
In-Reply-To: <81537.patch.bb46f897d139@nixpkgs.nixlore.dev>
References: <81537@nixpkgs.nixlore.dev> <81537.patch.bb46f897d139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81537#discussion_r387439071
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -7,13 +7,13 @@ with stdenv.lib;
> [...]
> +  version = "3.0.4";
>  
>    src = fetchFromGitHub {
>      owner = "OSGeo";
>      repo = "gdal";
>      rev = "v${version}";
> -    sha256 = "1rbyxmgmp27a5wvm4g70jr79bazhdl8q9rcch2b78m73njdv73xa";
> +    sha256 = "00a7q9wv8s1bmdhqxvixkq2afr8aibg3pkc76gg50r8lavf6j84c";

would you mind adding the following change to fix the build on darwin?
```diff
diff --git c/pkgs/development/libraries/gdal/default.nix i/pkgs/development/libraries/gdal/default.nix
index 7f3e796bbf1..0c16b2de240 100644
--- c/pkgs/development/libraries/gdal/default.nix
+++ i/pkgs/development/libraries/gdal/default.nix
@@ -13,7 +13,12 @@ stdenv.mkDerivation rec {
     owner = "OSGeo";
     repo = "gdal";
     rev = "v${version}";
-    sha256 = "00a7q9wv8s1bmdhqxvixkq2afr8aibg3pkc76gg50r8lavf6j84c";
+    sha256 = "0y33fi96bmkbnrgcgfg5ih0hw44k7093x4n8d81cbgcnz0b1hj7w";
+    # Remove unicode file names which leads to different checksums on HFS+
+    # vs. other filesystems because of unicode normalisation.
+    extraPostFetch = ''
+      rm -r $out/autotest/pyscripts/data/
+    '';
   };
 
   sourceRoot = "source/gdal";
```
