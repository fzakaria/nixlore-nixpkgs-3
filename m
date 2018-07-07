From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosdepth: init 0.2.3
Date: Sat, 07 Jul 2018 21:23:50 +0000
Message-ID: <43096.rc200822465@nixpkgs.nixlore.dev>
In-Reply-To: <43096.patch.59141de608a0@nixpkgs.nixlore.dev>
References: <43096@nixpkgs.nixlore.dev> <43096.patch.59141de608a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43096#discussion_r200822465
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/mosdepth/default.nix b/pkgs/applications/science/biology/mosdepth/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "docopt.nim";
> +    rev = "v0.6.5";
> +    sha256 = "0yx79m4jkdcazwlky55nwf39zj5kdhymrrdrjq29mahiwx83x5zr";
> +  };
> +
> +  buildInputs = [ nim ];
> +
> +  buildPhase = "nim -p:${hts-nim}/src -p:${docopt}/src c -d:release mosdepth.nim";

Does Nim require you to have the dependencies sources in order to use them?
