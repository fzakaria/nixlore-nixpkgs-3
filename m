From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systrayhelper: 0.0.4 -> 0.0.5
Date: Thu, 14 Mar 2019 14:46:56 +0000
Message-ID: <51652.rc265605253@nixpkgs.nixlore.dev>
In-Reply-To: <51652.patch.a28276bf593a@nixpkgs.nixlore.dev>
References: <51652@nixpkgs.nixlore.dev> <51652.patch.a28276bf593a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51652#discussion_r265605253
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/systrayhelper/default.nix b/pkgs/tools/misc/systrayhelper/default.nix
> @@ -29,6 +35,20 @@ buildGoPackage rec {
> [...]
>  
> +  enableParallelBuilding = true;
> +
> +  checkInputs = [ xvfb_run dbus i3 xdotool ];
> +  doCheck = stdenv.isLinux;
> +  # use the override.nix from the source to extract and watch tests
> +  checkPhase = ''
> +    export PATH=$PATH:$(pwd)/go/bin:${i3}/bin:${xdotool}/bin

Are `i3` and `xdotool` necessary here? I think `checkInputs` should add them to `$PATH` automatically.
