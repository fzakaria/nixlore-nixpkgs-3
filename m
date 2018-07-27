From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Allow postgresql to cross compile
Date: Fri, 27 Jul 2018 06:11:11 +0000
Message-ID: <44083.rc205676431@nixpkgs.nixlore.dev>
In-Reply-To: <44083.rc205054762@nixpkgs.nixlore.dev>
References: <44083@nixpkgs.nixlore.dev> <44083.rc205054762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44083#discussion_r205676431
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -14,8 +14,15 @@ let
>      outputs = [ "out" "lib" "doc" "man" ];
>      setOutputFlags = false; # $out retains configureFlags :-/
>  
> +    combinedLibXML2 = symlinkJoin {

Currently `libxml2` export headers in the `include/libxml2` folder in the Nix store, but the `CFLAGS` is pointing to `include` only. When `configure` is resolving `#include <libxml/parser.h>`, it is looking at the `include` folder only and this fails the `configure` checks.

The build works if I point the headers to `include/libxml2`. The question now is whether `libxml2` Nix expression evaluating correctly.
