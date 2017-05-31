From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] displayManager, windowManager, desktopManager: use extensible option types
Date: Wed, 31 May 2017 21:12:45 +0000
Message-ID: <20271.rc119475332@nixpkgs.nixlore.dev>
In-Reply-To: <20271.patch.210a7d95bad7@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev> <20271.patch.210a7d95bad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271#discussion_r119475332
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -171,6 +171,15 @@ in
>  
>      services.xserver.displayManager = {
>  
> +      enable = mkOption {

I think `select` makes more sense than any other name.  `enable` is too much tied to a boolean value, while `select` clearly suppose a finite set of options.  I would avoid the passive form here, as this is an input, and not a result.
