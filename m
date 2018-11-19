From: "cyraxjoe" <cyraxjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dockd: add new service
Date: Mon, 19 Nov 2018 20:32:21 +0000
Message-ID: <49734.rc234771505@nixpkgs.nixlore.dev>
In-Reply-To: <49734.rc234603136@nixpkgs.nixlore.dev>
References: <49734@nixpkgs.nixlore.dev> <49734.rc234603136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49734#discussion_r234771505
X-GitHub-Login: cyraxjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/dockd.nix b/nixos/modules/services/hardware/dockd.nix
> @@ -29,65 +31,131 @@ in
> [...]
> +        You have to define ONLY one of "undockHook" or "undockHookPath"
> +        '';
> +      }
> +      # if the dockHookPath is used, verify the path exists
> +      {
> +        assertion =
> +          if cfg.dockHookPath != "" then
> +          (builtins.pathExists cfg.dockHookPath) else true;

:thinking:  yeah, I never considered that when I added this assertion.
