From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: generate autocompletions from man pages
Date: Sun, 24 Feb 2019 22:25:24 +0000
Message-ID: <52464.rc259644239@nixpkgs.nixlore.dev>
In-Reply-To: <52464.rc259638874@nixpkgs.nixlore.dev>
References: <52464@nixpkgs.nixlore.dev> <52464.rc259638874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52464#discussion_r259644239
X-GitHub-Login: ghost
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

We do want splitting on spaces here though, since that is the format the nix attribute `paths`of type list is converted to.
I've opted for `set -f` instead.
Either way the paths in this variable are all nix store paths which afaik aren't allowed to contain any characters that could interfere here anyway, which was the rationale behind not quoting `$i` in the first place (just as it is the reason why `$out` isn't usually quoted).
