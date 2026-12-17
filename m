From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythia: fix the run path its plugins are found on
Date: Thu, 17 Dec 2026 17:46:25 +0000
Message-ID: <603815.rc4966540354@nixpkgs.nixlore.dev>
In-Reply-To: <603815.patch.1af5d3675451@nixpkgs.nixlore.dev>
References: <603815@nixpkgs.nixlore.dev> <603815.patch.1af5d3675451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603815#discussion_r4966540354
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217174625.kIa6PpTUlpSI6v9rPOmkRXjDWFPnIACNxsK1Ar9DKxE@z>

> diff --git a/pkgs/by-name/py/pythia/package.nix b/pkgs/by-name/py/pythia/package.nix
> @@ -57,6 +58,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  # Pythia opens its plugins by file name alone, e.g. libpythia8lhapdf6.so
> +  # for the PDF sets of LHAPDF, so they are looked up on the run path of
> +  # libpythia8. The Makefile makes that "../lib:$(PREFIX_LIB)", which Mach-O
> +  # reads as one directory, and one that does not exist.
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace-fail '-Wl,-rpath,../lib:$(PREFIX_LIB)' '-Wl,-rpath,$(PREFIX_LIB)'

Would be nice to report this upstream.
