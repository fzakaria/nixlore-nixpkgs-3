From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix android prebuilt ghc [Fixes #40194]
Date: Wed, 09 May 2018 17:09:04 +0000
Message-ID: <40210.rc187109816@nixpkgs.nixlore.dev>
In-Reply-To: <40210.rc186998337@nixpkgs.nixlore.dev>
References: <40210@nixpkgs.nixlore.dev> <40210.rc186998337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40210#discussion_r187109816
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.4.2.nix b/pkgs/development/compilers/ghc/8.4.2.nix
> @@ -79,6 +81,8 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "doc" ];
>  
> +  patches = [./8.4.2-hsc2hs-cross-build.patch];

Yeah I agree. Simple is better.
