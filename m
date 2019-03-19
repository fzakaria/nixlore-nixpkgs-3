From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Networkmanager: rename service to match upstream
Date: Tue, 19 Mar 2019 23:37:16 +0000
Message-ID: <51382.rc267138874@nixpkgs.nixlore.dev>
In-Reply-To: <51382.rc267130852@nixpkgs.nixlore.dev>
References: <51382@nixpkgs.nixlore.dev> <51382.rc267130852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51382#discussion_r267138874
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/modem-manager/default.nix b/pkgs/tools/networking/modem-manager/default.nix
> @@ -33,12 +33,9 @@ stdenv.mkDerivation rec {
> [...]
>    postInstall = ''
> -    # rename to modem-manager to be in style
> -    mv $out/etc/systemd/system/ModemManager.service $out/etc/systemd/system/modem-manager.service
> -
>      # systemd in NixOS doesn't use `systemctl enable`, so we need to establish
>      # aliases ourselves.
> -    ln -s $out/etc/systemd/system/modem-manager.service \
> +    ln --relative -s $out/etc/systemd/system/ModemManager.service \

@worldofpeace For context, idea was was the `--relative` would fix https://github.com/NixOS/nixpkgs/issues/41055.

I dropped this patch from the PR, we can follow up on that later.
