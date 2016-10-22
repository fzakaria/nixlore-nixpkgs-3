From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: build embedded, uwsgi: enable php plugin
Date: Sat, 22 Oct 2016 13:34:55 +0000
Message-ID: <19139.rc84577178@nixpkgs.nixlore.dev>
In-Reply-To: <19139.rc81454882@nixpkgs.nixlore.dev>
References: <19139@nixpkgs.nixlore.dev> <19139.rc81454882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19139#discussion_r84577178
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -228,6 +232,7 @@ let
>          pdo_mysqlSupport = config.php.pdo_mysql or true;
>          libxml2Support = config.php.libxml2 or true;
>          apxs2Support = config.php.apxs2 or (!stdenv.isDarwin);
> +        embedSupport = config.php.embed or false;

Is that needed? When compiling with both flags, php shows this message:

```
checking for embedded SAPI library support... configure: error: 
+--------------------------------------------------------------------+
|                        *** ATTENTION ***                           |
|                                                                    |
| You've configured multiple SAPIs to be build. You can build only   |
| one SAPI module plus CGI, CLI and FPM binaries at the same time.   |
+--------------------------------------------------------------------+
```

I think that's sufficient - maybe it will be possible to build multiple SAPIs in future PHP versions.
