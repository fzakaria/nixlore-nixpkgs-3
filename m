From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: 20180629 -> 20190324
Date: Mon, 25 Mar 2019 11:13:35 +0000
Message-ID: <58215.rc268590673@nixpkgs.nixlore.dev>
In-Reply-To: <58215.rc268455017@nixpkgs.nixlore.dev>
References: <58215@nixpkgs.nixlore.dev> <58215.rc268455017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58215#discussion_r268590673
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iputils/default.nix b/pkgs/os-specific/linux/iputils/default.nix
> @@ -21,46 +22,31 @@ in stdenv.mkDerivation {
> [...]
> +  nativeBuildInputs = [ meson ninja pkgconfig gettext libxslt.bin ];
>    buildInputs = [ libcap nettle ]
>      ++ optional (!stdenv.hostPlatform.isMusl) libidn2
>      ++ optional withNinfod openssl; # TODO: Build with nettle
>  
> -  buildFlags = "man all" + optionalString withNinfod " ninfod";
> -
> +  # TODO: Use meson (and add systemd)

Yes, it is not required anymore but I initially decided to keep it to avoid installing the following files:
```
│ +etc
│ +etc/systemd
│ +etc/systemd/system
│ +etc/systemd/system/ninfod.service
│ +etc/systemd/system/rarpd@.service
│ +etc/systemd/system/rdisc@.service
│ +sbin
│ +share/locale
│ +share/locale/ja
│ +share/locale/ja/LC_MESSAGES
│ +share/locale/ja/LC_MESSAGES/iputils.mo
```
But we should probably stick to the upstream defaults.
