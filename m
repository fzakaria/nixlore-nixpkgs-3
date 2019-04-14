From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxx: 1.1.0 -> 2.0.1
Date: Sun, 14 Apr 2019 09:47:44 +0000
Message-ID: <59188.rc275148635@nixpkgs.nixlore.dev>
In-Reply-To: <59188.patch.1a4072e90f8f@nixpkgs.nixlore.dev>
References: <59188@nixpkgs.nixlore.dev> <59188.patch.1a4072e90f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59188#discussion_r275148635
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

That is not very pretty. Is there no other way to solve this?
