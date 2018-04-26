From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tracker-miners: switch to meson, some tweaks
Date: Thu, 26 Apr 2018 11:35:41 +0000
Message-ID: <39534.rc184357107@nixpkgs.nixlore.dev>
In-Reply-To: <39534.patch.728013ad6844@nixpkgs.nixlore.dev>
References: <39534@nixpkgs.nixlore.dev> <39534.patch.728013ad6844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39534#discussion_r184357107
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/tracker-miners/default.nix b/pkgs/desktops/gnome-3/core/tracker-miners/default.nix
> @@ -51,11 +86,33 @@ in stdenv.mkDerivation rec {
> [...]
> +      --replace tracker_common_dep tracker_miners_common_dep
> +
> +    # fix libjpeg discovery
> +    substituteInPlace meson.build --replace "cc.find_library('libjpeg'" "dependency('libjpeg'"
> +  '';
> +
> +  preConfigure = ''
> +    mesonFlagsArray+=("-Ddbus_services=$out/share/dbus-1/services")

Maybe add todo comment so that we do not forget to replace it with placeholder when they are available.
