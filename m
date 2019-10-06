From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reliable epson
Date: Sun, 06 Oct 2019 11:22:38 +0000
Message-ID: <70491.rc331783906@nixpkgs.nixlore.dev>
In-Reply-To: <70491.rc331769486@nixpkgs.nixlore.dev>
References: <70491@nixpkgs.nixlore.dev> <70491.rc331769486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70491#discussion_r331783906
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epson-workforce-635-nx625-series/default.nix b/pkgs/misc/drivers/epson-workforce-635-nx625-series/default.nix
> @@ -13,7 +13,11 @@ in stdenv.mkDerivation rec {
>    version = "1.0.1";
>  
>    src = fetchurl {
> -    url = "https://download.ebz.epson.net/dsc/op/stable/SRPMS/${name}-${version}-1lsb3.2.src.rpm";
> +    # NOTE: Don't forget to update the webarchive link too!
> +    url = [
> +      "https://download.ebz.epson.net/dsc/op/stable/SRPMS/${name}-${version}-1lsb3.2.src.rpm";

Yep. Fixed it, now all should build.
