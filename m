From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbvisualizer: 9.5.7 -> 10.0.25
Date: Mon, 06 Jan 2020 09:55:46 +0000
Message-ID: <76918.rc363225389@nixpkgs.nixlore.dev>
In-Reply-To: <76918.patch.61e8212b2ab1@nixpkgs.nixlore.dev>
References: <76918@nixpkgs.nixlore.dev> <76918.patch.61e8212b2ab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76918#discussion_r363225389
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dbvisualizer/default.nix b/pkgs/applications/misc/dbvisualizer/default.nix
> @@ -1,11 +1,11 @@
> [...]
>  stdenv.mkDerivation {
> -  name = "dbvisualizer-9.5.7";
> +  name = "dbvisualizer-10.0.25";
>  
>    src = fetchurl {
> -    url = https://www.dbvis.com/product_download/dbvis-9.5.7/media/dbvis_unix_9_5_7.tar.gz;
> -    sha256 = "1xv4fw7cji2ffvv7z8vjl5lap512pj60s2ynihirrqld7pmklnyr";
> +    url = https://www.dbvis.com/product_download/dbvis-10.0.25/media/dbvis_unix_10_0_25.tar.gz;

```suggestion
    url = https://www.dbvis.com/product_download/dbvis-${version}/media/dbvis_unix_${stdenv.lib.strings.replaceChars ["."] ["_"] version}.tar.gz;
```
