From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Mon, 03 Feb 2020 18:46:39 +0000
Message-ID: <66528.rc374274371@nixpkgs.nixlore.dev>
In-Reply-To: <66528.rc374265548@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev> <66528.rc374265548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#discussion_r374274371
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gnum4/default.nix b/pkgs/development/tools/misc/gnum4/default.nix
> @@ -13,7 +13,14 @@ stdenv.mkDerivation {
>    configureFlags = [ "--with-syscmd-shell=${stdenv.shell}" ];
>  
>    # Upstream is aware of it; it may be in the next release.
> -  patches = [ ./s_isdir.patch ]
> +  patches =
> +    [
> +      ./s_isdir.patch
> +      (fetchurl {

This isn't a dynamically generated patch, just simple http(s) download.
