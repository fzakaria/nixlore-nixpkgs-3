From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: cleanup darwin bootstrapping
Date: Mon, 16 Jul 2018 15:29:49 +0000
Message-ID: <43561.rc202726555@nixpkgs.nixlore.dev>
In-Reply-To: <43561.rc202536432@nixpkgs.nixlore.dev>
References: <43561@nixpkgs.nixlore.dev> <43561.rc202536432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43561#discussion_r202726555
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/boot.nix b/pkgs/development/interpreters/python/cpython/2.7/boot.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
>    LDFLAGS = optionalString (!stdenv.isDarwin) "-lgcc_s";
>    NIX_CFLAGS_COMPILE = optionalString stdenv.isDarwin "-msse2";
>  
> -  buildInputs = optionals stdenv.isDarwin [ CF configd ];

Please do it in a separate commit, but within this PR.
