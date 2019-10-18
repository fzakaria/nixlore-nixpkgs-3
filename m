From: "multun" <multun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: 1.4 -> 1.5
Date: Fri, 18 Oct 2019 08:37:40 +0000
Message-ID: <71057.rc336377555@nixpkgs.nixlore.dev>
In-Reply-To: <71057.patch.392b36cc9fe5@nixpkgs.nixlore.dev>
References: <71057@nixpkgs.nixlore.dev> <71057.patch.392b36cc9fe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71057#discussion_r336377555
X-GitHub-Login: multun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/renderdoc/default.nix b/pkgs/applications/graphics/renderdoc/default.nix
> @@ -1,32 +1,34 @@
> [...]
> -    rev = "renderdoc-modified-6";
> -    sha256 = "00ykqlzx1k9iwqjlc54kfch7cnzsj53hxn7ql70dj3rxqzrnadc0";
> +    rev = "renderdoc-modified-7";
> +    sha256 = "15r2m5kcs0id64pa2fsw58qll3jyh71jzc04wy20pgsh2326zis6";
>    };
> +  pythonPackages = python3Packages;
>  in
>  stdenv.mkDerivation rec {

`s/stdenv.mkDerivation/mkDerivation/`

see [the manual](https://hydra.nixos.org/build/96804884/download/1/nixpkgs/manual.html#sec-language-qt)

The build otherwise fails for me with `/nix/store/[...]-stdenv-linux/setup: line 97: wrapQtApp: command not found`
