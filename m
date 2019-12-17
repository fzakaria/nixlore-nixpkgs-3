From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Tue, 17 Dec 2019 05:34:40 +0000
Message-ID: <75798.rc358603629@nixpkgs.nixlore.dev>
In-Reply-To: <75798.patch.cdbf3f78bfd1@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.patch.cdbf3f78bfd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r358603629
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -67,25 +68,29 @@ in stdenv.mkDerivation rec {
>    '';
>  
>    cmakeFlags = [
> -    "-DARROW_BUILD_TESTS=ON"
> +    "-DARROW_BUILD_TESTS=${if static then "OFF" else "ON"}"
>      "-DARROW_DEPENDENCY_SOURCE=SYSTEM"
> +    "-DARROW_JEMALLOC=${if static then "OFF" else "ON"}"

Let’s not set the option at all for non-static variant.
