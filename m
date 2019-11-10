From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Sun, 10 Nov 2019 09:47:33 +0000
Message-ID: <73151.rc344482281@nixpkgs.nixlore.dev>
In-Reply-To: <73151.patch.a266c6c3b991@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev> <73151.patch.a266c6c3b991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r344482281
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -156,7 +158,7 @@ let
>        ++ optional ( pdo_mysqlSupport || mysqliSupport ) "--with-mysql-sock=/run/mysqld/mysqld.sock"
>        ++ optional bcmathSupport "--enable-bcmath"
>        # FIXME: Our own gd package doesn't work, see https://bugs.php.net/bug.php?id=60108.
> -      ++ optionals gdSupport [
> +      ++ optionals (gdSupport && (versionOlder version "7.4")) [

Did you checked that GD is now enabled?
The flag has been changed https://github.com/php/php-src/blob/PHP-7.4/UPGRADING#L739
