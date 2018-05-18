From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/hydra: build a trivial derivation
Date: Fri, 18 May 2018 16:53:46 +0000
Message-ID: <40729.rc189330818@nixpkgs.nixlore.dev>
In-Reply-To: <40729.patch.47fc27b45620@nixpkgs.nixlore.dev>
References: <40729@nixpkgs.nixlore.dev> <40729.patch.47fc27b45620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40729#discussion_r189330818
X-GitHub-Login: xeji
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

Adding `time.timeZone = "UTC";` here will eliminate ugly time zone warnings from the test log.
