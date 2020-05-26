From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Tue, 26 May 2020 12:12:07 +0000
Message-ID: <86699.rc430364939@nixpkgs.nixlore.dev>
In-Reply-To: <86699.rc430109245@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev> <86699.rc430109245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#discussion_r430364939
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/hackage/default.nix b/pkgs/data/misc/hackage/default.nix
> @@ -1,6 +1,6 @@
> [...]
> -  sha256 = "0plf0kk0wj1lbmks09afyqrl70z0miwxzfk3zh7y2qiw3g5l1v0x";
> -}
> +# Hackage database snapshot, used by maintainers/scripts/regenerate-hackage-packages.sh
> +{ fetchFromGitHub }:
> +let
> +  pin = builtins.fromJSON (builtins.readFile ./pin.json);
> +in
> +  fetchFromGitHub (pin // { passthru.commit = pin.rev; })

In fact it is essential that either one of those PRs is merged before this one is because otherwise the script will not be able to find the versions used for generating the current hackage-packages.nix,
as I really wanted to avoid parsing the git commit messages in it.
