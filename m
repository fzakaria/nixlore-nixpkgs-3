From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: support proper networking in user session
Date: Fri, 21 Jun 2019 03:14:55 +0000
Message-ID: <53204.rc296082655@nixpkgs.nixlore.dev>
In-Reply-To: <53204.rc250386613@nixpkgs.nixlore.dev>
References: <53204@nixpkgs.nixlore.dev> <53204.rc250386613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53204#discussion_r296082655
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -113,14 +116,27 @@ in {
> [...]
>  
>    config = mkIf cfg.enable {
>  
> -    environment.systemPackages = with pkgs; [ libvirt libressl.nc cfg.qemuPackage ];
> +    environment = {
> +      # this file is expected in /etc/qemu and not sysconfdir (/var/lib)
> +      etc."qemu/bridge.conf".text = (lib.concatStringsSep "\n" (map (e:
> +        "allow ${e}") cfg.allowedBridges));

Nice, fixed.
