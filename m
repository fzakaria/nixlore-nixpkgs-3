From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrcpy: init at v1.2
Date: Tue, 31 Jul 2018 14:13:10 +0000
Message-ID: <44249.rc206544485@nixpkgs.nixlore.dev>
In-Reply-To: <44249.rc206524192@nixpkgs.nixlore.dev>
References: <44249@nixpkgs.nixlore.dev> <44249.rc206524192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44249#discussion_r206544485
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/scrcpy/default.nix b/pkgs/misc/scrcpy/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper meson ninja pkgconfig];
> +
> +  buildInputs = [ ffmpeg SDL2 ];
> +
> +  # Manually install the server jar to prevent Meson from "fixing" it
> +  preConfigure = ''
> +    echo -n > server/meson.build

I manually install it to work around the [weird elf error from Meson](https://gist.github.com/lukeadams/ab2877b7137a7ce25b3a035525047b41). I don't really have experience with meson and couldn't find a way to exclude the file from the [depfixer.py](https://github.com/mesonbuild/meson/blob/master/mesonbuild/scripts/depfixer.py) invocation.

depfixer has a `fix_jar` function, but due to a bug (???) it calls fix_rpath instead.
