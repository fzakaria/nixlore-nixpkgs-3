From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] Revert "nixos/acme: Fix allowKeysForGroup not applying immediately"
Date: Wed, 15 Apr 2020 21:47:45 +0000
Message-ID: <85333.rc409153748@nixpkgs.nixlore.dev>
In-Reply-To: <85333.patch.c51c67714089@nixpkgs.nixlore.dev>
References: <85333@nixpkgs.nixlore.dev> <85333.patch.c51c67714089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85333#discussion_r409153748
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -297,12 +297,7 @@ in
> [...]
>                      Type = "oneshot";
> -                    # With RemainAfterExit the service is considered active even
> -                    # after the main process having exited, which means when it
> -                    # gets changed, the activation phase restarts it, meaning
> -                    # the permissions of the StateDirectory get adjusted
> -                    # according to the specified group
> -                    RemainAfterExit = true;
> +                    SuccessExitStatus = [ "0" "1" ];

What's this for?
