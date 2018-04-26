From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tracker-miners: switch to meson, some tweaks
Date: Thu, 26 Apr 2018 10:25:55 +0000
Message-ID: <39534.rc184341229@nixpkgs.nixlore.dev>
In-Reply-To: <39534.rc184337262@nixpkgs.nixlore.dev>
References: <39534@nixpkgs.nixlore.dev> <39534.rc184337262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39534#discussion_r184341229
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/tracker-miners/default.nix b/pkgs/desktops/gnome-3/core/tracker-miners/default.nix
> @@ -51,6 +84,18 @@ in stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace src/tracker-extract/meson.build \
> +      --replace tracker_common_dep tracker_miners_common_dep
> +  '';
> +
> +  postFixup = ''
> +    ${glib.dev}/bin/glib-compile-schemas $out/share/gsettings-schemas/${name}/glib-2.0/schemas
> +    wrapProgram $out/libexec/tracker-writeback \
> +      --prefix LD_LIBRARY_PATH : $out/lib/tracker-miners-2.0

I'm not sure why, but it doesn't. I don't think there is an upstream bug report.
