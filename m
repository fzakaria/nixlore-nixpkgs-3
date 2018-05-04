From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] A selection of cross-compiling fixes
Date: Fri, 04 May 2018 05:20:05 +0000
Message-ID: <39420.rc185992604@nixpkgs.nixlore.dev>
In-Reply-To: <39420.rc185944248@nixpkgs.nixlore.dev>
References: <39420@nixpkgs.nixlore.dev> <39420.rc185944248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39420#discussion_r185992604
X-GitHub-Login: Ericson2314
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

That assumption does make sense to me. That this would work is very odd. Does it actually *run* or just build? I'd think just the latter.
