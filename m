From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: generate autocompletions from man pages
Date: Sun, 24 Feb 2019 20:36:05 +0000
Message-ID: <52464.rc259638874@nixpkgs.nixlore.dev>
In-Reply-To: <52464.patch.5cc63776472e@nixpkgs.nixlore.dev>
References: <52464@nixpkgs.nixlore.dev> <52464.patch.5cc63776472e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52464#discussion_r259638874
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -169,18 +178,75 @@ in
> [...]
> +              }:
> +          let
> +            args = removeAttrs args_ [ "name" "postBuild" ]
> +              // { inherit preferLocalBuild allowSubstitutes; }; # pass the defaults
> +          in pkgs.runCommand name args
> +            ''
> +              mkdir -p $out
> +              for i in $paths; do

`$paths` should be quoted, see https://github.com/koalaman/shellcheck/wiki/Sc2086
