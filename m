From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/hydra: build a trivial derivation
Date: Tue, 05 Jun 2018 07:53:53 +0000
Message-ID: <40729.rc192978157@nixpkgs.nixlore.dev>
In-Reply-To: <40729.rc189330818@nixpkgs.nixlore.dev>
References: <40729@nixpkgs.nixlore.dev> <40729.rc189330818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40729#discussion_r192978157
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hydra/default.nix b/nixos/tests/hydra/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  };
> +
> +  machine =
> +    { config, pkgs, ... }:
> +
> +    {
> +      virtualisation.memorySize = 1024;
> +      environment.systemPackages = [ createTrivialProject pkgs.jq ];

I'm not able to find these warnings. Could you paste an example? Are they in the nix-build output or in the generated html test log?
