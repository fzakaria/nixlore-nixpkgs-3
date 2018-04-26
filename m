From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tracker-miners: switch to meson, some tweaks
Date: Thu, 26 Apr 2018 11:58:58 +0000
Message-ID: <39534.rc184362731@nixpkgs.nixlore.dev>
In-Reply-To: <39534.rc184361795@nixpkgs.nixlore.dev>
References: <39534@nixpkgs.nixlore.dev> <39534.rc184361795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39534#discussion_r184362731
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/tracker-miners/default.nix b/pkgs/desktops/gnome-3/core/tracker-miners/default.nix
> @@ -51,11 +86,38 @@ in stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace src/tracker-extract/10-flac.rule --replace audio/x-flac audio/flac
> +
> +    # bug (typo) in upstream meson.build
> +    substituteInPlace src/tracker-extract/meson.build \
> +      --replace tracker_common_dep tracker_miners_common_dep
> +
> +    # fix libjpeg discovery
> +    substituteInPlace meson.build --replace "cc.find_library('libjpeg'" "dependency('libjpeg'"

This should probably be upstreamed. If I put `libjpeg` on `LIBRARY_PATH`, build fails with exit code 1.
