From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixiecore: init
Date: Sat, 28 Mar 2020 04:43:48 +0000
Message-ID: <83406.rc399618991@nixpkgs.nixlore.dev>
In-Reply-To: <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
References: <83406@nixpkgs.nixlore.dev> <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83406#discussion_r399618991
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -0,0 +1,133 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = "Log more things that aren't directly related to booting a recognized client";
> +      };
> +
> +      dhcpNoBind = mkOption {
> +        type = types.bool;
> +        default = false;

This option does not work because pixiecore does not run as root.
I think this needs some conditional.
