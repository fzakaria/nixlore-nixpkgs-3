From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for `js-unknown-ghcjs` -- for 19.03
Date: Mon, 02 Sep 2019 05:26:47 +0000
Message-ID: <67359.rc319809877@nixpkgs.nixlore.dev>
In-Reply-To: <67359@nixpkgs.nixlore.dev>
References: <67359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67359#discussion_r319809877
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    postPatch =
> -    lib.optionalString ((stdenv.hostPlatform != stdenv.buildPlatform && stdenv.hostPlatform.libc == "msvcrt") || stdenv.cc.nativeLibc)
> +    lib.optionalString ((stdenv.hostPlatform != stdenv.buildPlatform && stdenv.hostPlatform.libc == "msvcrt") || (stdenv.cc != null && stdenv.cc.nativeLibc))

I'm going to merge without that for now, but we can get back to it tomorrow / in a few hours.
