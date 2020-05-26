From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Tue, 26 May 2020 00:58:57 +0000
Message-ID: <86699.rc430109245@nixpkgs.nixlore.dev>
In-Reply-To: <86699.patch.1c8851e1889f@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev> <86699.patch.1c8851e1889f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#discussion_r430109245
X-GitHub-Login: cdepillabout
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

@hyperfekt I was under the impression that this file was getting updated automatically every so often.

If you change it's format here, I can imagine that it will no longer be able to be updated automatically.
