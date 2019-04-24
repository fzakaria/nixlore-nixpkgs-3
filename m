From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/packagekit: make it not error out + test
Date: Wed, 24 Apr 2019 08:47:56 +0000
Message-ID: <60146.rc278017547@nixpkgs.nixlore.dev>
In-Reply-To: <60146.rc277973216@nixpkgs.nixlore.dev>
References: <60146@nixpkgs.nixlore.dev> <60146.rc277973216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60146#discussion_r278017547
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/packagekit.nix b/nixos/modules/services/misc/packagekit.nix
> @@ -33,26 +33,32 @@ in
> [...]
>    };
>  
>    config = mkIf cfg.enable {
>  
> -    services.dbus.packages = [ pkgs.packagekit ];
> +    services.dbus.packages = with pkgs; [ packagekit ];
>  
>      systemd.services.packagekit = {

We definitely can - I didn't know that upstream provided that. Fixed.
