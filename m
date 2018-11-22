From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sky: init at 2.1.7369
Date: Thu, 22 Nov 2018 10:08:00 +0000
Message-ID: <50911.rc235666487@nixpkgs.nixlore.dev>
In-Reply-To: <50911.patch.c1e95a3efb89@nixpkgs.nixlore.dev>
References: <50911@nixpkgs.nixlore.dev> <50911.patch.c1e95a3efb89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50911#discussion_r235666487
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/sky/default.nix b/pkgs/applications/networking/instant-messengers/sky/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    patchelf --set-rpath $out/lib:${stdenv.lib.makeLibraryPath buildInputs} $out/lib/libfreerdp.so.2.0.0
> +    patchelf --set-rpath $out/lib:${stdenv.lib.makeLibraryPath buildInputs} $out/lib/libopenh264.so.0
> +    patchelf --set-rpath $out/lib:${stdenv.lib.makeLibraryPath buildInputs} $out/lib/librdtk.so.1.1.0
> +    patchelf --set-rpath $out/lib:${stdenv.lib.makeLibraryPath buildInputs} $out/lib/libSDL-1.3.so.0.0.0
> +    patchelf --set-rpath $out/lib:${stdenv.lib.makeLibraryPath buildInputs} $out/lib/libsipw.so.1.0.0
> +    patchelf --set-rpath $out/lib:${stdenv.lib.makeLibraryPath buildInputs} $out/lib/libwinpr.so.1.1.0
> +    patchelf --set-rpath $out/lib:${stdenv.lib.makeLibraryPath buildInputs} $out/lib/libxfreerdp-client.so.2.0.0
> +    patchelf --set-rpath $out/lib:${stdenv.lib.makeLibraryPath buildInputs} --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $out/bin/sky

I'm guessing `autoPatchelfHook` doesn't work here?
