From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feature/xonotic module
Date: Mon, 30 Mar 2020 17:55:08 +0000
Message-ID: <83761.rc400383912@nixpkgs.nixlore.dev>
In-Reply-To: <83761.patch.20bd4749630e@nixpkgs.nixlore.dev>
References: <83761@nixpkgs.nixlore.dev> <83761.patch.20bd4749630e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83761#discussion_r400383912
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/xonotic.nix b/nixos/modules/services/games/xonotic.nix
> @@ -0,0 +1,88 @@
> [...]
> +        ExecStart = "${pkgs.xonotic-dedicated}/bin/xonotic-dedicated -userdir ${userDir}";
> +        Restart = "always";
> +        User = "xonotic";
> +        WorkingDirectory = userDir;
> +      };
> +
> +      preStart = let
> +          configFile = pkgs.writeText "server.cfg" ''

weird indentation
