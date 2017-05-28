From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnuradio: [3.7.10.1->3.7.11] [Enable Darwin support]
Date: Sun, 28 May 2017 04:09:15 +0000
Message-ID: <26144.rc118832693@nixpkgs.nixlore.dev>
In-Reply-To: <26144.rc118816549@nixpkgs.nixlore.dev>
References: <26144@nixpkgs.nixlore.dev> <26144.rc118816549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26144#discussion_r118832693
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnuradio/default.nix b/pkgs/applications/misc/gnuradio/default.nix
> @@ -45,21 +56,50 @@ stdenv.mkDerivation rec {
> [...]
>    postInstall = ''
>      printf "backend : Qt4Agg\n" > "$out/share/gnuradio/matplotlibrc"
>  
>      for file in "$out"/bin/* "$out"/share/gnuradio/examples/*/*.py; do
>          wrapProgram "$file" \
>              --prefix PYTHONPATH : $PYTHONPATH:$(toPythonPath "$out") \
> -            --set MATPLOTLIBRC "$out/share/gnuradio"
> +            --set MATPLOTLIBRC "$out/share/gnuradio" ${stdenv.lib.optionalString stdenv.isDarwin " --set DYLD_FRAMEWORK_PATH /System/Library/Frameworks"}

👍
