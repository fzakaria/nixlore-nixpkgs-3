From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Sun, 10 Nov 2019 12:42:17 +0000
Message-ID: <73151.rc344489842@nixpkgs.nixlore.dev>
In-Reply-To: <73151.patch.a266c6c3b991@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev> <73151.patch.a266c6c3b991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r344489842
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -113,8 +114,9 @@ let
>        configureFlags = [
>          "--with-config-file-scan-dir=/etc/php.d"
>        ]
> -      ++ optional (versionOlder version "7.3") "--with-pcre-regex=${pcre.dev} PCRE_LIBDIR=${pcre}"
> -      ++ optional (versionAtLeast version "7.3") "--with-pcre-regex=${pcre2.dev} PCRE_LIBDIR=${pcre2}"
> +      ++ optional ((versionOlder version "7.3") && (!versionAtLeast version "7.4")) "--with-pcre-regex=${pcre.dev} PCRE_LIBDIR=${pcre}"

`v < 7.3 && !(v ≥ 7.4) = v < 7.3 && v < 7.4 = v < 7.3`
```suggestion
      ++ optional (versionOlder version "7.3") "--with-pcre-regex=${pcre.dev} PCRE_LIBDIR=${pcre}"
```
