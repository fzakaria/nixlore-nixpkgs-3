From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] A selection of cross-compiling fixes
Date: Thu, 03 May 2018 21:40:05 +0000
Message-ID: <39420.rc185944248@nixpkgs.nixlore.dev>
In-Reply-To: <39420.patch.d23f71deaa16@nixpkgs.nixlore.dev>
References: <39420@nixpkgs.nixlore.dev> <39420.patch.d23f71deaa16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39420#discussion_r185944248
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -76,8 +76,8 @@ stdenv.mkDerivation rec {
>      ++ stdenv.lib.optional c-aresSupport "--enable-ares=${c-ares}"
>      ++ stdenv.lib.optional gssSupport "--with-gssapi=${kerberos.dev}";
>  
> -  CXX = "c++";
> -  CXXCPP = "c++ -E";
> +  CXX = "${stdenv.cc.targetPrefix}c++";
> +  CXXCPP = "${stdenv.cc.targetPrefix}c++ -E";

This works as-is for me as well?
```console
$ nix build -f channel:nixos-unstable --arg crossSystem '(import <nixpkgs/lib>).systems.examples.aarch64-multiplatform-musl' curl
```
