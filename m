From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bitwig-studio2: 2.3.5 -> 2.4.3
Date: Wed, 30 Jan 2019 08:46:55 +0000
Message-ID: <53451.rc252160706@nixpkgs.nixlore.dev>
In-Reply-To: <53451.patch.d8b08e7ea6e6@nixpkgs.nixlore.dev>
References: <53451@nixpkgs.nixlore.dev> <53451.patch.d8b08e7ea6e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53451#discussion_r252160706
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio1.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio1.nix
> @@ -67,22 +76,11 @@ stdenv.mkDerivation rec {
> [...]
> -      patchelf \
> -        --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) \
> -        $f && \
>        wrapProgram $f \
>          --prefix PATH : "${binPath}" \
> -        --prefix LD_LIBRARY_PATH : "${libPath}" \
> +        "''${gappsWrapperArgs[@]}" \
>          --set LD_PRELOAD "${libxkbcommon.out}/lib/libxkbcommon.so" || true

It might be a bit cleaner though to just extend `gappsWrapperArgs` and remove `dontWrapGApps`

```
gappsWrapperArgs+=("--prefix" "PATH" ":" "${binPath}")
gappsWrapperArgs+=("--set" "LD_PRELOAD" "${libxkbcommon.out}/lib/libxkbcommon.so")
```
