From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: fix darwin build
Date: Mon, 30 Jul 2018 18:53:25 +0000
Message-ID: <44200.rc206283188@nixpkgs.nixlore.dev>
In-Reply-To: <44200.rc206148438@nixpkgs.nixlore.dev>
References: <44200@nixpkgs.nixlore.dev> <44200.rc206148438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44200#discussion_r206283188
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

The way libraries are linked is a bit different on darwin, we link directly against libraries using their absolute path instead of using RPATH. I could have worked around it with DYLD_LIBRARY_PATH, but that's a bit harder and probably more brittle.
