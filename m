From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pkgs.nixos function
Date: Sun, 17 Dec 2017 15:58:30 +0000
Message-ID: <32422.rc157372170@nixpkgs.nixlore.dev>
In-Reply-To: <32422.patch.1441806c27f3@nixpkgs.nixlore.dev>
References: <32422@nixpkgs.nixlore.dev> <32422.patch.1441806c27f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32422#discussion_r157372170
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19467,6 +19467,49 @@ with pkgs;
> [...]
> +   *              call this function, unless you have included a module
> +   *              that overrides NixPkgs.
> +   */
> +  nixosEvaluate = { modules, system ? super.system }:
> +    import (pkgs.path + "/nixos/lib/eval-config.nix") {
> +      inherit modules system;
> +      pkgs = self;
> +    };

Any reasons to not have short-cuts such as:
https://github.com/NixOS/nixpkgs/blob/master/nixos/default.nix#L35-L39
