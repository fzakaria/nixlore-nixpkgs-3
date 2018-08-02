From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: 10.2.17 -> 10.3.15
Date: Thu, 02 Aug 2018 12:06:23 +0000
Message-ID: <44343.rc207201158@nixpkgs.nixlore.dev>
In-Reply-To: <44343.patch.a3da901ec7df@nixpkgs.nixlore.dev>
References: <44343@nixpkgs.nixlore.dev> <44343.patch.a3da901ec7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44343#discussion_r207201158
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -37,53 +37,46 @@ common = rec { # attributes common to both builds
> [...]
> +   '';
>  
>    patches = [ ./cmake-includedir.patch ./include-dirs-path.patch ]
>      ++ stdenv.lib.optional stdenv.cc.isClang ./clang-isfinite.patch;
>  
>    cmakeFlags = [
>      "-DBUILD_CONFIG=mysql_release"
> +    "-DCMAKE_BUILD_TYPE=Release"

This should already be the default. (see cmake setup hook)
