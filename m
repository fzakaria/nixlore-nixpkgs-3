From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: fix darwin build
Date: Mon, 30 Jul 2018 18:39:57 +0000
Message-ID: <44200.rc206278904@nixpkgs.nixlore.dev>
In-Reply-To: <44200.rc206148438@nixpkgs.nixlore.dev>
References: <44200@nixpkgs.nixlore.dev> <44200.rc206148438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44200#discussion_r206278904
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -29,17 +29,20 @@ stdenv.mkDerivation rec {
> [...]
>      ]
> -  # jq is linked to libjq:
> +    # jq is linked to libjq:
>      ++ stdenv.lib.optional (!stdenv.isDarwin) "LDFLAGS=-Wl,-rpath,\\\${libdir}";
>  
> -  installCheckPhase = "$bin/bin/jq --help >/dev/null";
>    doInstallCheck = true;
> -  doCheck = true;

All this does is run the tests after the libraries are installed installed to $lib instead of before, the tests failed because the libjq wasn't in the expected install location yet.
