From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Sun, 10 Nov 2019 12:44:07 +0000
Message-ID: <73151.rc344489918@nixpkgs.nixlore.dev>
In-Reply-To: <73151.patch.a266c6c3b991@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev> <73151.patch.a266c6c3b991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r344489918
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -133,8 +135,8 @@ let
>        ++ optional mhashSupport "--with-mhash"
>        ++ optional curlSupport "--with-curl=${curl.dev}"
>        ++ optional zlibSupport "--with-zlib=${zlib.dev}"
> -      ++ optional libxml2Support "--with-libxml-dir=${libxml2.dev}"
> -      ++ optional (!libxml2Support) [
> +      ++ optional (libxml2Support && (versionOlder version "7.4")) "--with-libxml-dir=${libxml2.dev}"

What happens to libxml support on 7.4?
