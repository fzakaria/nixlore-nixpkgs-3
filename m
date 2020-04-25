From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez-alsa: fix installation of D-Bus policy and alsa config
Date: Sat, 25 Apr 2020 17:10:18 +0000
Message-ID: <85991.rc415103084@nixpkgs.nixlore.dev>
In-Reply-To: <85991.rc415087178@nixpkgs.nixlore.dev>
References: <85991@nixpkgs.nixlore.dev> <85991.rc415087178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85991#discussion_r415103084
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bluetooth/bluez-alsa/default.nix b/pkgs/tools/bluetooth/bluez-alsa/default.nix
> @@ -31,8 +31,8 @@ stdenv.mkDerivation rec {
>    ++ optional aacSupport fdk_aac;
>  
>    configureFlags = [
> -    "--with-alsaplugindir=\$out/lib/alsa-lib"
> -    "--with-dbusconfdir=\$out/etc/dbus-1"
> +    "--with-alsaplugindir=${placeholder "out"}/lib/alsa-lib"
> +    "--with-dbusconfdir=${placeholder "out"}/etc/dbus-1/system.d"

Thanks! Fixed.
