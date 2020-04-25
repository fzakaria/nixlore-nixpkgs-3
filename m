From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez-alsa: fix installation of D-Bus policy and alsa config
Date: Sat, 25 Apr 2020 15:41:58 +0000
Message-ID: <85991.rc415087178@nixpkgs.nixlore.dev>
In-Reply-To: <85991.patch.3605fc7a7902@nixpkgs.nixlore.dev>
References: <85991@nixpkgs.nixlore.dev> <85991.patch.3605fc7a7902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85991#discussion_r415087178
X-GitHub-Login: worldofpeace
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

```suggestion
    "--with-dbusconfdir=${placeholder "out"}/share/dbus-1/system.d"
```

that's a deprecated directory https://github.com/openSUSE/snapper/pull/492
