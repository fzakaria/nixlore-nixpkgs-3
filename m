From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] Revert "nixos/acme: Fix allowKeysForGroup not applying immediately"
Date: Wed, 15 Apr 2020 21:52:32 +0000
Message-ID: <85333.rc409155949@nixpkgs.nixlore.dev>
In-Reply-To: <85333.rc409153748@nixpkgs.nixlore.dev>
References: <85333@nixpkgs.nixlore.dev> <85333.rc409153748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85333#discussion_r409155949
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

Maybe an artifact of reverting. The `SuccessExitStatus` thing was removed in 1e3607d331a650e958b48e0c6a9231e68dd023f8
