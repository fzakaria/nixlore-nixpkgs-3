From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Remove bison2
Date: Tue, 07 Jan 2020 21:17:28 +0000
Message-ID: <77051.rc363955002@nixpkgs.nixlore.dev>
In-Reply-To: <77051.rc363434160@nixpkgs.nixlore.dev>
References: <77051@nixpkgs.nixlore.dev> <77051.rc363434160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77051#discussion_r363955002
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/platform/libgnomeprint/default.nix b/pkgs/desktops/gnome-2/platform/libgnomeprint/default.nix
> @@ -9,10 +9,16 @@ stdenv.mkDerivation rec {
>      sha256 = "1034ec8651051f84d2424e7a1da61c530422cc20ce5b2d9e107e1e46778d9691";
>    };
>  
> -  patches = [ ./bug653388.patch ];
> +  patches = [
> +    ./bug653388.patch
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/pld-linux/libgnomeprint/54c0f9c3675b86c53f6d77a5bc526ce9ef0e38cd/bison3.patch";

Sorry but I still don't see any redirects, am I missing something ?
```
$ curl -i https://raw.githubusercontent.com/pld-linux/libgnomeprint/54c0f9c3675b86c53f6d77a5bc526ce9ef0e38cd/bison3.patch
HTTP/1.1 200 OK
Content-Security-Policy: default-src 'none'; style-src 'unsafe-inline'; sandbox
Strict-Transport-Security: max-age=31536000
X-Content-Type-Options: nosniff
X-Frame-Options: deny
X-XSS-Protection: 1; mode=block
ETag: "1cd24aa0b36cef0e4f1f75d2fc67a7c39e237c03eccec949cde4a43031cef9b5"
Content-Type: text/plain; charset=utf-8
Cache-Control: max-age=300
X-Geo-Block-List:
X-GitHub-Request-Id: AAA4:4EFD:6B46:8A15:5E14F4CD
Content-Length: 773
Accept-Ranges: bytes
Date: Tue, 07 Jan 2020 21:14:54 GMT
Via: 1.1 varnish
Connection: keep-alive
X-Served-By: cache-fra19173-FRA
X-Cache: MISS
X-Cache-Hits: 0
X-Timer: S1578431694.169775,VS0,VE175
Vary: Authorization,Accept-Encoding
Access-Control-Allow-Origin: *
X-Fastly-Request-ID: be2fb08d025b3fa84c6f1aad90fbed1e36239a6f
Expires: Tue, 07 Jan 2020 21:19:54 GMT
Source-Age: 0

--- libgnomeprint-2.18.8/libgnomeprint/grammar.y.orig   2010-02-09 13:32:51.000000000 +0100
+++ libgnomeprint-2.18.8/libgnomeprint/grammar.y        2013-11-03 21:44:59.859877696 +0100
@@ -6,8 +6,6 @@
 #include <libgnomeprint/types.h>
 #include <libgnomeprint/gnome-print-filter.h>

-#define YYPARSE_PARAM graph
-
 static void
 set_value_from_string (GParamSpec *pspec, GValue *v, const gchar *s)
 {
@@ -99,7 +97,7 @@
 }

 static int yylex (void *lvalp);
-static int yyerror (const char *s);
+static int yyerror (graph_t *g, const char *s);
 %}

 %union {
@@ -117,6 +115,7 @@
 %type <p> pool

 %pure_parser
+%parse-param { graph_t *graph }

 %start graph
 %%
@@ -185,7 +184,7 @@
 %%

 static int
-yyerror (const char *s)
+yyerror (graph_t *g, const char *s)
 {
        return -1;
 }
```
