From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Mon, 11 Nov 2019 02:11:05 +0000
Message-ID: <73151.rc344536125@nixpkgs.nixlore.dev>
In-Reply-To: <73151.patch.a266c6c3b991@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev> <73151.patch.a266c6c3b991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r344536125
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -61,6 +62,7 @@ let
>    , xmlrpcSupport ? (config.php.xmlrpc or false) && (libxml2Support)
>    , cgotoSupport ? config.php.cgoto or false
>    , valgrindSupport ? (config.php.valgrind or true) && (versionAtLeast version "7.2")
> +  , ipv6Support ? config.php.ipv6 or false

we should default to enabling this
