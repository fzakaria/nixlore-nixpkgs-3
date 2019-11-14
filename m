From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: i686bundled only on i686 systems
Date: Thu, 14 Nov 2019 15:52:27 +0000
Message-ID: <73398.rc346394002@nixpkgs.nixlore.dev>
In-Reply-To: <73398.patch.15723d7f40eb@nixpkgs.nixlore.dev>
References: <73398@nixpkgs.nixlore.dev> <73398.patch.15723d7f40eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73398#discussion_r346394002
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -147,7 +147,7 @@ in {
>        etc."qemu/bridge.conf".text = lib.concatMapStringsSep "\n" (e:
>          "allow ${e}") cfg.allowedBridges;
>        systemPackages = with pkgs; [ libvirt libressl.nc iptables cfg.qemuPackage ];
> -      etc.ethertypes.source = "${iptables}/etc/ethertypes";
> +      etc.ethertypes.source = "${pkgs.iptables}/etc/ethertypes";

Seams like an unrelated change, which slipped in
