From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosdepth: init 0.2.3
Date: Sat, 07 Jul 2018 21:18:46 +0000
Message-ID: <43096.rc200822356@nixpkgs.nixlore.dev>
In-Reply-To: <43096.patch.59141de608a0@nixpkgs.nixlore.dev>
References: <43096@nixpkgs.nixlore.dev> <43096.patch.59141de608a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43096#discussion_r200822356
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/mosdepth/default.nix b/pkgs/applications/science/biology/mosdepth/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sha256 = "0yx79m4jkdcazwlky55nwf39zj5kdhymrrdrjq29mahiwx83x5zr";
> +  };
> +
> +  buildInputs = [ nim ];
> +
> +  buildPhase = "nim -p:${hts-nim}/src -p:${docopt}/src c -d:release mosdepth.nim";
> +  installPhase = "install -Dt $out/bin mosdepth";
> +  fixupPhase = "patchelf --set-rpath ${stdenv.cc.cc.lib}/lib:${makeLibraryPath [ stdenv.cc.cc htslib pcre ]} $out/bin/mosdepth";

Should be the same as `--set-rpath "${stdenv.lib.makeLibraryPath [ stdenv.cc.cc htslib pcre ]}"`
