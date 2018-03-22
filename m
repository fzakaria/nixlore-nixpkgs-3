From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] [WIP] mingw-w64 for haskell cross compilation with ghc.
Date: Thu, 22 Mar 2018 11:31:21 +0000
Message-ID: <37254.rc176387267@nixpkgs.nixlore.dev>
In-Reply-To: <37254.rc175261624@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev> <37254.rc175261624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254#discussion_r176387267
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
> @@ -161,7 +175,11 @@ stdenv.mkDerivation rec {
>    # zsh and other shells are smart about `{ghc}` but bash isn't, and doesn't
>    # treat that as a unary `{x,y,z,..}` repetition.
>    postInstall = ''
> -    paxmark m $out/lib/${name}/bin/${if targetPlatform != hostPlatform then "ghc" else "{ghc,haddock}"}

Sounds good-- probably can collapse this to just `{ghc,haddock}` if we check for existence anyway.
