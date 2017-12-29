From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: Fix cross, again
Date: Fri, 29 Dec 2017 22:41:42 +0000
Message-ID: <33186.rc159109028@nixpkgs.nixlore.dev>
In-Reply-To: <33186.patch.cc44e04472bf@nixpkgs.nixlore.dev>
References: <33186@nixpkgs.nixlore.dev> <33186.patch.cc44e04472bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33186#discussion_r159109028
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -164,6 +164,20 @@ stdenv.mkDerivation {
>        set +u
>      '';
>  
> +  emulation = let

I think I will move this to the lib, with some of the other misc per-tool stuff / provide a way for `{build,host,target}Platform` (e.g. via `crossConfig`) to override it. That, however, is a non-hash-breaking change so no reason to rush it now.
