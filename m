From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Switch to Nix 2.0
Date: Sat, 03 Mar 2018 16:27:23 +0000
Message-ID: <34636.rc172021484@nixpkgs.nixlore.dev>
In-Reply-To: <34636.rc172021380@nixpkgs.nixlore.dev>
References: <34636@nixpkgs.nixlore.dev> <34636.rc172021380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34636#discussion_r172021484
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -116,14 +116,22 @@ in rec {
> [...]
> -  nixStable = (common rec {
> +  nix1 = (common rec {
>      name = "nix-1.11.16";
>      src = fetchurl {
>        url = "http://nixos.org/releases/nix/${name}/${name}.tar.xz";
>        sha256 = "0ca5782fc37d62238d13a620a7b4bff6a200bab1bd63003709249a776162357c";
>      };
>    }) // { perl-bindings = nixStable; };

Well, I see it's wrong, as `nixStable` itself has no perl stuff inside, but I still don't know surely if it should be `nixStable.perl-bindings` or `perl-bindings { nix = nix1; }`.
