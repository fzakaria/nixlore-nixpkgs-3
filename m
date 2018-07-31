From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrcpy: init at v1.2
Date: Tue, 31 Jul 2018 17:39:17 +0000
Message-ID: <44249.rc206619623@nixpkgs.nixlore.dev>
In-Reply-To: <44249.rc206524192@nixpkgs.nixlore.dev>
References: <44249@nixpkgs.nixlore.dev> <44249.rc206524192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44249#discussion_r206619623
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

Hmm so the version in nixpkgs (0.46.1) doesn't have [fix_jar](https://github.com/mesonbuild/meson/blob/0.46.1/mesonbuild/scripts/depfixer.py#L288). Updating meson to 0.47.1 may fix it
