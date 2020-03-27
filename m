From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-daemon: Organize buildMachine options with a submodule
Date: Fri, 27 Mar 2020 10:45:09 +0000
Message-ID: <83104.rc399177367@nixpkgs.nixlore.dev>
In-Reply-To: <83104.patch.5395397fd6ab@nixpkgs.nixlore.dev>
References: <83104@nixpkgs.nixlore.dev> <83104.patch.5395397fd6ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83104#discussion_r399177367
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -192,50 +192,132 @@ in
> [...]
> +            };
> +            speedFactor = mkOption {
> +              type = types.int;
> +              default = 1;
> +              description = ''
> +                The relative speed of this builder. This is an arbitrary integer
> +                that indicates the speed of this builder, relative to other
> +                builders.

What does the number mean? Is higher faster? This is important to make clear, because a lot of relative numbers in Nix(OS) prioritize the lower numbers.
