From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: 10.2.17 -> 10.3.15
Date: Sat, 04 Aug 2018 08:03:23 +0000
Message-ID: <44343.rc207702785@nixpkgs.nixlore.dev>
In-Reply-To: <44343.patch.a3da901ec7df@nixpkgs.nixlore.dev>
References: <44343@nixpkgs.nixlore.dev> <44343.patch.a3da901ec7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44343#discussion_r207702785
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -50,8 +50,8 @@ common = rec { # attributes common to both builds
>    cmakeFlags = [
>      "-DBUILD_CONFIG=mysql_release"
>      "-DMANUFACTURER=NixOS.org"
> -    "-DDEFAULT_CHARSET=utf8"
> -    "-DDEFAULT_COLLATION=utf8_general_ci"
> +    "-DDEFAULT_CHARSET=utf8mb4"

For those who wonder what the difference is: https://stackoverflow.com/questions/30074492/what-is-the-difference-between-utf8mb4-and-utf8-charsets-in-mysql
