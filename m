From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Wed, 15 May 2019 11:13:21 +0000
Message-ID: <61366.rc284203206@nixpkgs.nixlore.dev>
In-Reply-To: <61366.rc283501920@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev> <61366.rc283501920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#discussion_r284203206
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-file-manager/default.nix b/pkgs/desktops/deepin/dde-file-manager/default.nix
> @@ -0,0 +1,235 @@
> [...]
> +
> +  buildInputs = [
> +    avfs                   # recommended
> +    dde-dock                # build
> +    dde-polkit-agent
> +    dde-qt-dbus-factory    # build arch ?
> +    deepin-anything        # build run [amd64 i386]
> +    deepin-movie-reborn      # build arch

Talking about `deepin-movie-reborn`:

In [Void Linux](https://github.com/void-linux/void-packages/tree/master/srcpkgs/deepin-movie-reborn) there are the base and the devel packages. The devel has:
- `usr/lib/pkgconfig`
- `usr/include`
- `usr/lib/*.so`

In [Debian](https://salsa.debian.org/pkg-deepin-team/deepin-movie-reborn/tree/master/debian) there are 3 packages:
- **deepin-movie**: Deepin movie player (_depends on libdmr0.1_)
  - `usr/bin/deepin-movie`
  - `usr/share/applications/deepin-movie.desktop`
  - `usr/share/deepin-movie/translations/*.qm`
  - `usr/share/icons/*`
- **libdmr-dev**: Deepin movie player - widget library (development files) (_depends on libdmr0.1_)
  - `usr/include/libdmr/*.h`
  - `usr/lib/*/libdmr.so`
  - `usr/lib/*/pkgconfig/libdmr.pc`
- **libdmr0.1**: Deepin movie player - widget library 
  - `usr/lib/*/libdmr.so.*`

NixOS with `outputs = [ "out" "dev" ]` automatically gives for the `dev` output:
  - `usr/include/libdmr/*.h`
  - `usr/lib/pkgconfig/libdmr.pc`

If I have understood correctly, the idea is to split `deepin-movie-reborn` so that `dde-file-manager` (which uses `libdmr` from `deepin-movie-reborn`) can be compiled and run without requiring the full `deepin-movie-reborn` package.

@worldofpeace, in face of this, is it more reasonable to have `outputs = [ "out" "lib" "dev" ]`, with `out` depending on `lib`? If so, how to expresses the runtime dependency of `out` on `lib`?

Then `dde-file-manager` would have `dev` in `nativeBuildInputs` and `lib` in `buildInputs`.

Or should I do something different from what I mentioned above?
