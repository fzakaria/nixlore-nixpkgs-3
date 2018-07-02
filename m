From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: fix darwin build
Date: Mon, 02 Jul 2018 23:06:25 +0000
Message-ID: <42894.rc199644655@nixpkgs.nixlore.dev>
In-Reply-To: <42894.patch.0c4595a9b68e@nixpkgs.nixlore.dev>
References: <42894@nixpkgs.nixlore.dev> <42894.patch.0c4595a9b68e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42894#discussion_r199644655
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/3.7/default.nix b/pkgs/development/interpreters/python/cpython/3.7/default.nix
> @@ -63,6 +63,12 @@ in stdenv.mkDerivation {
>  
>    patches = [
>      ./no-ldconfig.patch
> +
> +    # Fixes darwin build.
> +    (fetchpatch {
> +      url = https://github.com/LnL7/cpython/commit/6750bb7abfb13775e1bae3143099ead4dea68d6a.patch;

Why do you download the patch from your fork instead of including it in Nixpkgs? This makes it harder for others to change it.

It seems that this patch is better (and may be proposed for inclusion upstream):
```
 #ifdef HAVE_LIBUTIL_H
 #include <libutil.h>
-#else
+#endif /* HAVE_LIBUTIL_H */
 #ifdef HAVE_UTIL_H
 #include <util.h>
 #endif /* HAVE_UTIL_H */
-#endif /* HAVE_LIBUTIL_H */
```
