From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: 10.3.15 -> 10.3.17
Date: Thu, 01 Aug 2019 14:17:54 +0000
Message-ID: <63355.rc309721191@nixpkgs.nixlore.dev>
In-Reply-To: <63355.patch.21e891efd1aa@nixpkgs.nixlore.dev>
References: <63355@nixpkgs.nixlore.dev> <63355.patch.21e891efd1aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63355#discussion_r309721191
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -27,30 +28,32 @@ galeraLibs = buildEnv {
> [...]
> -    ++ optionals stdenv.isDarwin [
> +  patches = [
> +    ./cmake-includedir.patch
> +    ./cmake-libmariadb-includedir.patch
> +  ] ++ optionals stdenv.isDarwin [
>        # Derived from "Fixed c++11 narrowing error"
>        # https://github.com/MariaDB/server/commit/a0dfefb0f8a47145e599a5f1b0dc576fa7634b92
>        ./fix-c++11-narrowing-error.patch

This patch is already included in the release.
