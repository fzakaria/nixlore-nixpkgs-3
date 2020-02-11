From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftw: Re-enable OpenMP with non-GCC and musl
Date: Tue, 11 Feb 2020 12:39:33 +0000
Message-ID: <79815.rc377609018@nixpkgs.nixlore.dev>
In-Reply-To: <79815.patch.a72367ae3157@nixpkgs.nixlore.dev>
References: <79815@nixpkgs.nixlore.dev> <79815.patch.a72367ae3157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79815#discussion_r377609018
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
> @@ -32,7 +38,7 @@ stdenv.mkDerivation {
>      # all x86_64 have sse2
>      # however, not all float sizes fit
>      ++ optional (stdenv.isx86_64 && (precision == "single" || precision == "double") )  "--enable-sse2"
> -    ++ optional (stdenv.cc.isGNU && !stdenv.hostPlatform.isMusl) "--enable-openmp"
> +    ++ [ "--enable-openmp" ]

Keeping this here instead of moving it up to avoid mass-rebuilds on normal Linux.
