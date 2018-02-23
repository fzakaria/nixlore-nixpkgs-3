From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Switch to Nix 2.0
Date: Fri, 23 Feb 2018 21:00:05 +0000
Message-ID: <34636.rc170366523@nixpkgs.nixlore.dev>
In-Reply-To: <34636.patch.fab12188b855@nixpkgs.nixlore.dev>
References: <34636@nixpkgs.nixlore.dev> <34636.patch.fab12188b855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34636#discussion_r170366523
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -116,14 +116,22 @@ in rec {
> [...]
>  
> +  nixStable = (common rec {
> +    name = "nix-2.0";
> +    src = fetchurl {
> +      url = "http://nixos.org/releases/nix/${name}/${name}.tar.xz";
> +      sha256 = "7024d327314bf92c1d3e6cccd944929828a44b24093954036bfb0115a92f5a14";
> +    };
> +  }) // { perl-bindings = perl-bindings { nix = nixStable; }; };

I thought Nix 2.0 removed the dependency on Perl?
