From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Low-impact cross fixes, batch 2
Date: Sun, 07 Jan 2018 17:35:55 +0000
Message-ID: <33480.rc160055458@nixpkgs.nixlore.dev>
In-Reply-To: <33480.patch.2bdaa0724673@nixpkgs.nixlore.dev>
References: <33480@nixpkgs.nixlore.dev> <33480.patch.2bdaa0724673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33480#discussion_r160055458
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libomxil-bellagio/default.nix b/pkgs/development/libraries/libomxil-bellagio/default.nix
> @@ -8,7 +8,10 @@ stdenv.mkDerivation rec {
>      url = "mirror://sourceforge/omxil/omxil/Bellagio%20${version}/${name}.tar.gz";
>      sha256 = "0k6p6h4npn8p1qlgq6z3jbfld6n1bqswzvxzndki937gr0lhfg2r";
>    };
> -  
> +
> +  configureFlags =
> +    stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ "ac_cv_func_malloc_0_nonnull=yes" ];

Same might not be needed
