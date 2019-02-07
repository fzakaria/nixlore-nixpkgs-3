From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra: 2018-08-07 -> 2019-02-01
Date: Thu, 07 Feb 2019 15:43:03 +0000
Message-ID: <55101.rc254737508@nixpkgs.nixlore.dev>
In-Reply-To: <55101.rc254585515@nixpkgs.nixlore.dev>
References: <55101@nixpkgs.nixlore.dev> <55101.rc254585515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55101#discussion_r254737508
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hydra/default.nix b/nixos/tests/hydra/default.nix
> @@ -1,77 +1,92 @@
> [...]
>      '';
> -})
> +  };
> +
> +  callTest = f: f { inherit system pkgs; };
> +
> +  hydraPkgs = {
> +    nixStable = hydra: (hydra.override { nix = pkgs.nixStable; });

I updated the test, thanks.
