From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.mosh: refactor
Date: Sun, 03 Jun 2018 21:09:47 +0000
Message-ID: <41375.rc192602475@nixpkgs.nixlore.dev>
In-Reply-To: <41375.rc192567069@nixpkgs.nixlore.dev>
References: <41375@nixpkgs.nixlore.dev> <41375.rc192567069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41375#discussion_r192602475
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

fine, just ping me when it's ready.
