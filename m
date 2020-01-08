From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: don't fail on systemd.packages duplicates
Date: Wed, 08 Jan 2020 09:08:13 +0000
Message-ID: <77294.rc364126281@nixpkgs.nixlore.dev>
In-Reply-To: <77294.patch.1c2e27e4d55d@nixpkgs.nixlore.dev>
References: <77294@nixpkgs.nixlore.dev> <77294.patch.1c2e27e4d55d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77294#discussion_r364126281
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-lib.nix b/nixos/modules/system/boot/systemd-lib.nix
> @@ -147,7 +147,13 @@ in rec {
>        done
>  
>        # Symlink all units provided listed in systemd.packages.
> -      for i in ${toString cfg.packages}; do
> +      packages="${toString cfg.packages}"

Would not `toString (lib.unique cfg.packages)` work?
