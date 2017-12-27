From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Clean up multi-arch tools and usage
Date: Wed, 27 Dec 2017 18:39:31 +0000
Message-ID: <33087.rc158853219@nixpkgs.nixlore.dev>
In-Reply-To: <33087.patch.831c71eea34d@nixpkgs.nixlore.dev>
References: <33087@nixpkgs.nixlore.dev> <33087.patch.831c71eea34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33087#discussion_r158853219
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5603,11 +5597,11 @@ with pkgs;
> [...]
> -  gccStdenv = if (!stdenv.isDarwin) then stdenv else stdenv.override {
> +  gccStdenv = if stdenv.cc.isGNU then stdenv else stdenv.override {
>      allowedRequisites = null;
>      cc = gcc;
> -    # Include unwrapped binaries like AS, etc. and remove libcxx/libcxxabi
> -    extraBuildInputs = [ stdenv.cc.cc ];
> +    # Remove libcxx/libcxxabi
> +    extraBuildInputs = [ ];

This breaks `tests.cc-wrapper-gcc` on darwin, but there's probably a nicer way to fix it.
