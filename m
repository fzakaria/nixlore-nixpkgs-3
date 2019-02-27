From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: generate autocompletions from man pages
Date: Wed, 27 Feb 2019 10:51:26 +0000
Message-ID: <56446.rc260692928@nixpkgs.nixlore.dev>
In-Reply-To: <56446.rc260619666@nixpkgs.nixlore.dev>
References: <56446@nixpkgs.nixlore.dev> <56446.rc260619666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56446#discussion_r260692928
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -169,6 +169,71 @@ in
> [...]
> +          dontBuild = true;
> +          installPhase = ''
> +            mkdir -p $out
> +            cp * $out/
> +          '';
> +        };
> +        generateCompletions = package: pkgs.runCommand
> +          "${package.name}_fish-completions"

I thought it's better to separate it clearly from the name of the package which usually already includes dashes.
