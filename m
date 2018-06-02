From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.mosh: refactor
Date: Sat, 02 Jun 2018 18:42:01 +0000
Message-ID: <41375.rc192567069@nixpkgs.nixlore.dev>
In-Reply-To: <41375.patch.7c34c28cfaac@nixpkgs.nixlore.dev>
References: <41375@nixpkgs.nixlore.dev> <41375.patch.7c34c28cfaac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41375#discussion_r192567069
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mosh.nix b/nixos/modules/programs/mosh.nix
> @@ -16,10 +16,28 @@ in
> [...]
> +      default = true;
> +      type = lib.types.bool;
> +    };
>    };
>  
>    config = mkIf cfg.enable {
> -    environment.systemPackages = with pkgs; [ mosh ];
> +    environment.systemPackages = [ ( pkgs.mosh.override { inherit (cfg) withUtempter; } ) ];

This will trigger a local rebuild of `mosh` if `withUtempter=true;` because Hydra only builds the default version.

You could add `mosh-with-utempter = mosh.override { withUtempter = true; }` to `pkgs/top-level/all-packages.nix` to have Hydra build that version too. 

Or you can build mosh with utempter support by default, provided it doesn't break when the setuid wrapper is missing.
