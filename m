From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 13:36:53 +0000
Message-ID: <50835.rc235003601@nixpkgs.nixlore.dev>
In-Reply-To: <50835.patch.79b94624686b@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev> <50835.patch.79b94624686b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#discussion_r235003601
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.11.nix b/pkgs/development/compilers/go/1.11.nix
> @@ -132,27 +138,35 @@ stdenv.mkDerivation rec {
> [...]
> -  # just want the generic `cc` here.
> -  CC = if stdenv.isDarwin then "clang" else "cc";
> +  # {CC,CXX}_FOR_TARGET must be only set for cross compilation case as go expect those
> +  # to be different from CC/CXX
> +  CC_FOR_TARGET = optionalString (stdenv.hostPlatform != stdenv.buildPlatform)
> +    "${stdenv.cc.targetPrefix}cc";
> +  CXX_FOR_TARGET = optionalString (stdenv.hostPlatform != stdenv.buildPlatform)
> +    "${stdenv.cc.targetPrefix}c++";

This is probably not even required.
