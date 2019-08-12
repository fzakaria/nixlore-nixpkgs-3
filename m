From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default.nix: More thoroughly explain the macOS upgrade process
Date: Mon, 12 Aug 2019 03:10:44 +0000
Message-ID: <46207.rc312771691@nixpkgs.nixlore.dev>
In-Reply-To: <46207.patch.5dd13aa023c9@nixpkgs.nixlore.dev>
References: <46207@nixpkgs.nixlore.dev> <46207.patch.5dd13aa023c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46207#discussion_r312771691
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/default.nix b/default.nix
> @@ -1,15 +1,26 @@
> [...]
>  
>      This version of Nixpkgs requires Nix >= ${requiredVersion}, please upgrade:
>  
>      - If you are running NixOS, `nixos-rebuild' can be used to upgrade your system.
>  
> -    - Alternatively, with Nix > 2.0 `nix upgrade-nix' can be used to imperatively
> -      upgrade Nix. You may use `nix-env --version' to check which version you have.
> +    - If you have a multi-user Nix installation on macOS, update Nix by running:

Can we detect this scenario so we don't give confusing instructions to the user?

Alternatively, could we instead update the install script to detect an existing multi-user install and clean it up appropriately?
