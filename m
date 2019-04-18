From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxx: 1.1.0 -> 2.0.1
Date: Thu, 18 Apr 2019 19:47:55 +0000
Message-ID: <59188.rc276808408@nixpkgs.nixlore.dev>
In-Reply-To: <59188.rc275148635@nixpkgs.nixlore.dev>
References: <59188@nixpkgs.nixlore.dev> <59188.rc275148635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59188#discussion_r276808408
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/maxx.nix b/nixos/modules/services/x11/desktop-managers/maxx.nix
> @@ -13,6 +13,12 @@ in {
>    config = mkIf (xcfg.enable && cfg.enable) {
>      environment.systemPackages = [ pkgs.maxx ];
>  
> +    # there is hardcoded path in binaries
> +    system.activationScripts.setup-maxx = ''
> +      mkdir -p /opt
> +      ln -sfn ${pkgs.maxx}/opt/MaXX /opt

It's unfortunate that the package is closed source.
