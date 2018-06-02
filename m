From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.mosh: refactor
Date: Sat, 02 Jun 2018 20:52:10 +0000
Message-ID: <41375.rc192570179@nixpkgs.nixlore.dev>
In-Reply-To: <41375.rc192567069@nixpkgs.nixlore.dev>
References: <41375@nixpkgs.nixlore.dev> <41375.rc192567069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41375#discussion_r192570179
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

> In any case: compiling against utempter without having the wrapper in place has no negative consequences. /var/run/utmp will not be written, but mosh continues working.

Then I believe it is better to build `mosh` with `utempter` support by default, so we don't have to maintain two variants. It shouldn't add much to closure size, and simplifies the module.
