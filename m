From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra: 2018-08-07 -> 2019-02-01
Date: Thu, 07 Feb 2019 08:37:46 +0000
Message-ID: <55101.rc254585515@nixpkgs.nixlore.dev>
In-Reply-To: <55101.patch.1649b4899fb9@nixpkgs.nixlore.dev>
References: <55101@nixpkgs.nixlore.dev> <55101.patch.1649b4899fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55101#discussion_r254585515
X-GitHub-Login: nlewo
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

In order to simplify a bit this test, I think we could override `pkgs.hydra` directly instead of providing `hydra` as function argument.
Otherwise, LGTM.
