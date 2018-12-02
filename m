From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadow: create setuid wrapper for chsh
Date: Sun, 02 Dec 2018 17:50:46 +0000
Message-ID: <51270.rc238107717@nixpkgs.nixlore.dev>
In-Reply-To: <51270.patch.925b028f1779@nixpkgs.nixlore.dev>
References: <51270@nixpkgs.nixlore.dev> <51270.patch.925b028f1779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51270#discussion_r238107717
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
> @@ -108,8 +108,9 @@ in
> [...]
>        newuidmap.source = "${pkgs.shadow.out}/bin/newuidmap";
>        newgidmap.source = "${pkgs.shadow.out}/bin/newgidmap";
> -    } // (if config.users.mutableUsers then {
> +    } // (lib.optionalAttrs config.users.mutableUsers {
> +      chsh.source      = "${pkgs.shadow.out}/bin/chsh";
>        passwd.source    = "${pkgs.shadow.out}/bin/passwd";
> -    } else {});
> +    });

These parens are unnecessary.
