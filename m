From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] NixOS: use overlays when nixpkgs.pkgs is set
Date: Sat, 10 Nov 2018 12:26:51 +0000
Message-ID: <49256.rc232450847@nixpkgs.nixlore.dev>
In-Reply-To: <49256.patch.b60dccbf4f02@nixpkgs.nixlore.dev>
References: <49256@nixpkgs.nixlore.dev> <49256.patch.b60dccbf4f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49256#discussion_r232450847
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -128,12 +132,17 @@ in
> [...]
> 
> -        Ignored when `nixpkgs.pkgs` is set.
> +        If `nixpkgs.pkgs` is set, overlays specified here
> +        will be applied after the overlays that were already present
> +        in `nixpkgs.pkgs`.
> +
> +        Note that other options such as `nixpkgs.config` will
> +        be ignored when `nixpkgs.pkgs` is set.

These 2 lines should move to `nixpkgs.pkgs` option's documentation.
