From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Networkmanager: rename service to match upstream
Date: Mon, 17 Jun 2019 14:06:47 +0000
Message-ID: <51382.rc294315132@nixpkgs.nixlore.dev>
In-Reply-To: <51382.rc250425852@nixpkgs.nixlore.dev>
References: <51382@nixpkgs.nixlore.dev> <51382.rc250425852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51382#discussion_r294315132
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/modem-manager/default.nix b/pkgs/tools/networking/modem-manager/default.nix
> @@ -27,30 +27,16 @@ stdenv.mkDerivation rec {
> [...]
> -    while rmdir $DIR 2>/dev/null; do
> -      DIR="$(dirname "$DIR")"
> -    done
> -
>      # systemd in NixOS doesn't use `systemctl enable`, so we need to establish
>      # aliases ourselves.
> -    ln -s $out/etc/systemd/system/modem-manager.service \
> +    ln -s $out/etc/systemd/system/ModemManager.service \

I'm not sure - can you check if the suggested change fixes #41055, and if it does, open a PR?
