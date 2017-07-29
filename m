From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: use patchelf instead of LD_LIBRARY_PATH
Date: Sat, 29 Jul 2017 19:40:46 +0000
Message-ID: <27737.rc130226972@nixpkgs.nixlore.dev>
In-Reply-To: <27737.patch.06bcac90bb15@nixpkgs.nixlore.dev>
References: <27737@nixpkgs.nixlore.dev> <27737.patch.06bcac90bb15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27737#discussion_r130226972
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/alacritty/default.nix b/pkgs/applications/misc/alacritty/default.nix
> @@ -31,25 +43,19 @@ buildRustPackage rec {
> [...]
>      for f in $(find target/release -maxdepth 1 -type f); do
>        cp $f $out/bin
>      done;
> -    wrapProgram $out/bin/alacritty --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath buildInputs}"
> +    patchelf --set-rpath "${stdenv.lib.makeLibraryPath rpathLibs}" $out/bin/alacritty
>    '';
>  
> +  dontPatchELF = true;

If we go this route  by using `patchelf` the platform should also exclude `darwin`. The current build fails anyway: https://hydra.nixos.org/eval/1378396?filter=alacritty&compare=1378360&full=
