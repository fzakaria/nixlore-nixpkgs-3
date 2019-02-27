From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: generate autocompletions from man pages
Date: Wed, 27 Feb 2019 07:29:34 +0000
Message-ID: <56446.rc260620832@nixpkgs.nixlore.dev>
In-Reply-To: <56446.patch.3731835efce7@nixpkgs.nixlore.dev>
References: <56446@nixpkgs.nixlore.dev> <56446.patch.3731835efce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56446#discussion_r260620832
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -169,6 +169,71 @@ in
> [...]
> +          name = "fish_patched-completion-generator";
> +          srcs = [
> +            "${pkgs.fish}/share/fish/tools/create_manpage_completions.py"
> +            "${pkgs.fish}/share/fish/tools/deroff.py"
> +          ];
> +          unpackCmd = "cp $curSrc $(basename $curSrc)";
> +          sourceRoot = ".";
> +          patches = [ (pkgs.writeText "fish_completion-generator_patch" ''

Why not put that patch in its own file?
