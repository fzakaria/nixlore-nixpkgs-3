From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lxd: add package options for LXC, LXD and ZFS
Date: Mon, 23 Dec 2019 05:05:37 +0000
Message-ID: <73902.rc360767319@nixpkgs.nixlore.dev>
In-Reply-To: <73902.patch.ccb3846596fa@nixpkgs.nixlore.dev>
References: <73902@nixpkgs.nixlore.dev> <73902.patch.ccb3846596fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73902#discussion_r360767319
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
> @@ -26,11 +27,37 @@ in
> [...]
> +        description = ''
> +          The LXC package to use with LXD (required for AppArmor profiles).
> +        '';
> +      };
> +
> +      zfsPackage = mkOption {
> +        type = types.package;
> +        default = with pkgs; if zfsCfg.enableUnstable then zfsUnstable else zfs;

To avoid manual rebuilds if `enableUnstable` is set, please also provide a `defaultText` option.
