From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] NixOS: use overlays when nixpkgs.pkgs is set
Date: Sat, 27 Oct 2018 23:45:14 +0000
Message-ID: <49256.rc228729936@nixpkgs.nixlore.dev>
In-Reply-To: <49256.patch.b60dccbf4f02@nixpkgs.nixlore.dev>
References: <49256@nixpkgs.nixlore.dev> <49256.patch.b60dccbf4f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49256#discussion_r228729936
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -128,12 +132,14 @@ in
> [...]
>          takes as an argument the <emphasis>original</emphasis> Nixpkgs.
>          The first argument should be used for finding dependencies, and
>          the second should be used for overriding recipes.
> 
> -        Ignored when `nixpkgs.pkgs` is set.
> +        If `nixpkgs.pkgs` is set, overlays specified here
> +        will be applied after the overlays that were already present
> +        in `nixpkgs.pkgs`.

Please note, that this will still ignore `nixpkgs.config`, as mentioned in https://github.com/NixOS/nixpkgs/pull/47684#discussion_r228699469.
