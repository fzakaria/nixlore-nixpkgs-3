From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluez: also install gatttools
Date: Sun, 05 Mar 2017 22:22:40 +0000
Message-ID: <23540.rc104326368@nixpkgs.nixlore.dev>
In-Reply-To: <23540.patch.a524ed566909@nixpkgs.nixlore.dev>
References: <23540@nixpkgs.nixlore.dev> <23540.patch.a524ed566909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23540#discussion_r104326368
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/bluez5_28.nix b/pkgs/os-specific/linux/bluez/bluez5_28.nix
> @@ -51,6 +51,7 @@ in stdenv.mkDerivation rec {
>    # FIXME: Move these into a separate package to prevent Bluez from
>    # depending on Python etc.
>    postInstall = ''
> +    cp ./attrib/gatttool $out/bin/gatttool

the version of bluez you are currently modifying is only used by libreoffice. Is this indented? Otherwise there is bluez5.nix in the same directory
