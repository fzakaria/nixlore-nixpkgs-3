From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxnd, libndtypes: refactor add support for darwin
Date: Thu, 13 Sep 2018 19:13:43 +0000
Message-ID: <46578.rc217502131@nixpkgs.nixlore.dev>
In-Reply-To: <46578.patch.5a944e422390@nixpkgs.nixlore.dev>
References: <46578@nixpkgs.nixlore.dev> <46578.patch.5a944e422390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46578#discussion_r217502131
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxnd/default.nix b/pkgs/development/libraries/libxnd/default.nix
> @@ -17,10 +17,9 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  configureFlags = [ "XND_INCLUDE='-I${libndtypes}/include'"
> -                     "XND_LINK='-L${libndtypes}/lib'" ];
> -
> -  makeFlags = [ "CONFIGURE_LDFLAGS='-shared'" ];
> +  # Override linker with cc (symlink to either gcc or clang)
> +  # Library expects to use cc for linking
> +  configureFlags = [ "LD=cc" ];

ditto
