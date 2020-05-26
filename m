From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Tue, 26 May 2020 12:04:02 +0000
Message-ID: <86699.rc430360674@nixpkgs.nixlore.dev>
In-Reply-To: <86699.rc430109245@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev> <86699.rc430109245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#discussion_r430360674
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

There was an update from time to time but it was not in sync with the version used to generate hackage-packages.nix. I opened NixOS/cabal2nix#456 and NixOS/cabal2nix#457 to make sure that is the case in the future.
