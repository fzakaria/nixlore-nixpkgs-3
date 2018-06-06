From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/hydra: build a trivial derivation
Date: Wed, 06 Jun 2018 16:09:27 +0000
Message-ID: <40729.rc193469009@nixpkgs.nixlore.dev>
In-Reply-To: <40729.rc189330818@nixpkgs.nixlore.dev>
References: <40729@nixpkgs.nixlore.dev> <40729.rc189330818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40729#discussion_r193469009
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

Ok, fixed thanks (this is only visible with sandboxed builds).
