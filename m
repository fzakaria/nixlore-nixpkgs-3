From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: generate autocompletions from man pages
Date: Wed, 27 Feb 2019 07:28:07 +0000
Message-ID: <56446.rc260620521@nixpkgs.nixlore.dev>
In-Reply-To: <56446.patch.3731835efce7@nixpkgs.nixlore.dev>
References: <56446@nixpkgs.nixlore.dev> <56446.patch.3731835efce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56446#discussion_r260620521
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -169,6 +169,71 @@ in
> [...]
> +              find $package/share/man -type f | xargs python ${patchedGenerator}/create_manpage_completions.py --directory $out >/dev/null
> +            fi
> +          '';
> +      in
> +        pkgs.buildEnv {
> +          name = "system_fish-completions";
> +          ignoreCollisions = true;
> +          paths = map generateCompletions config.environment.systemPackages;

Is there a way to make this work not only for the packages in `systemPackages` but also for `programs.*.enable = true`?
