From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Networkmanager: rename service to match upstream
Date: Thu, 24 Jan 2019 00:25:59 +0000
Message-ID: <51382.rc250425852@nixpkgs.nixlore.dev>
In-Reply-To: <51382.patch.3f9ac24d5310@nixpkgs.nixlore.dev>
References: <51382@nixpkgs.nixlore.dev> <51382.patch.3f9ac24d5310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51382#discussion_r250425852
X-GitHub-Login: danbst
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

While you are here
```suggestion
    ln --relative -s $out/etc/systemd/system/ModemManager.service \
```
This should fix https://github.com/NixOS/nixpkgs/issues/41055.
