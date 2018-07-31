From: "DeltaEvo" <DeltaEvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrcpy: init at v1.2
Date: Tue, 31 Jul 2018 15:02:13 +0000
Message-ID: <44249.rc206564594@nixpkgs.nixlore.dev>
In-Reply-To: <44249.rc206524192@nixpkgs.nixlore.dev>
References: <44249@nixpkgs.nixlore.dev> <44249.rc206524192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44249#discussion_r206564594
X-GitHub-Login: DeltaEvo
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

This is very strange, I didn't have this issue when i was creating the package because I was at an old version of nixpkgs, I think this is the new version of meson https://github.com/mesonbuild/meson/commit/c70a051e9352639440532ad969d9b7c215a3e699 Perhaps this commit
