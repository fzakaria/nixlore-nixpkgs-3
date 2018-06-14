From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm: Remove unneeded libcxxabi dependencies
Date: Thu, 14 Jun 2018 19:12:25 +0000
Message-ID: <41952.rc195539763@nixpkgs.nixlore.dev>
In-Reply-To: <41952.rc195525300@nixpkgs.nixlore.dev>
References: <41952@nixpkgs.nixlore.dev> <41952.rc195525300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41952#discussion_r195539763
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/llvm.nix b/pkgs/development/compilers/llvm/5/llvm.nix
> @@ -43,7 +43,8 @@ in stdenv.mkDerivation (rec {
>      ++ stdenv.lib.optional enableManpages python.pkgs.sphinx;
>  
>    buildInputs = [ libxml2 libffi ]
> -    ++ stdenv.lib.optionals stdenv.isDarwin [ libcxxabi ];
> +    # TODO(@Ericson2314): Remove next mass rebuild
> +    ++ stdenv.lib.optionals (stdenv.isDarwin && stdenv.hostPlatform == stdenv.buildPlatform) [ libcxxabi ];

@LnL7 I just built llvm 6 didn't use a it bunch. I am working on this for LLVM 5 too with bootstrapping, so I guess it's retroactively tested? :/
