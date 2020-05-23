From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/documentation: add option to generate caches
Date: Sat, 23 May 2020 18:51:54 +0000
Message-ID: <86489.rc429569542@nixpkgs.nixlore.dev>
In-Reply-To: <86489.rc429106431@nixpkgs.nixlore.dev>
References: <86489@nixpkgs.nixlore.dev> <86489.rc429106431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86489#discussion_r429569542
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -187,7 +197,30 @@ in
>        environment.systemPackages = [ pkgs.man-db ];
>        environment.pathsToLink = [ "/share/man" ];
>        environment.extraOutputsToInstall = [ "man" ] ++ optional cfg.dev.enable "devman";
> -      environment.etc."man.conf".source = "${pkgs.man-db}/etc/man_db.conf";
> +      environment.etc."man_db.conf".text =
> +        let
> +          manualPages = pkgs.symlinkJoin {

Done, but I haven't tested it yet because some major package appears to be broken in staging.
