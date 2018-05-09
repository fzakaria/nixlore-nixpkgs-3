From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix android prebuilt ghc [Fixes #40194]
Date: Wed, 09 May 2018 10:30:28 +0000
Message-ID: <40210.rc186998337@nixpkgs.nixlore.dev>
In-Reply-To: <40210.patch.9dadb9e3cb20@nixpkgs.nixlore.dev>
References: <40210@nixpkgs.nixlore.dev> <40210.patch.9dadb9e3cb20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40210#discussion_r186998337
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.4.2.nix b/pkgs/development/compilers/ghc/8.4.2.nix
> @@ -79,6 +81,8 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "doc" ];
>  
> +  patches = [./8.4.2-hsc2hs-cross-build.patch];

@Ericson2314 Should this be unconditional like this? It's harmless on the normal build, but will require a rebuild of GHC 8.4.2.
