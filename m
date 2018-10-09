From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: 10.2.17 -> 10.3.15
Date: Tue, 09 Oct 2018 08:19:59 +0000
Message-ID: <44343.rc223600471@nixpkgs.nixlore.dev>
In-Reply-To: <44343.patch.a3da901ec7df@nixpkgs.nixlore.dev>
References: <44343@nixpkgs.nixlore.dev> <44343.patch.a3da901ec7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44343#discussion_r223600471
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -50,39 +50,37 @@ common = rec { # attributes common to both builds
>    cmakeFlags = [
>      "-DBUILD_CONFIG=mysql_release"
>      "-DMANUFACTURER=NixOS.org"
> -    "-DDEFAULT_CHARSET=utf8"
> -    "-DDEFAULT_COLLATION=utf8_general_ci"
> +    "-DDEFAULT_CHARSET=utf8mb4"
> +    "-DDEFAULT_COLLATION=utf8mb4_unicode_ci"

I think we should prefer switching to `utf8mb4_unicode_520_ci`, which follows Unicode 5.2.0, over `utf8mb4_unicode_ci`, which follows Unicode 4.0.0. Source: https://dev.mysql.com/doc/refman/5.6/en/charset-collation-names.html

While 5.2.0 is still outdated, it is reported to sort characters more accurately than 4.0.0.
Oh my god this charset and collation naming “scheme” is madness. :man_facepalming:
