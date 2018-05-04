From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] A selection of cross-compiling fixes
Date: Fri, 04 May 2018 03:12:26 +0000
Message-ID: <39420.rc185984077@nixpkgs.nixlore.dev>
In-Reply-To: <39420.rc185944248@nixpkgs.nixlore.dev>
References: <39420@nixpkgs.nixlore.dev> <39420.rc185944248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39420#discussion_r185984077
X-GitHub-Login: bgamari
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

I'll admit I didn't test this one. I had assumed that `c++` would either not exist or refer to the host compiler.
