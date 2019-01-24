From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Thu, 24 Jan 2019 16:59:58 +0000
Message-ID: <54425.rc250693371@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc250646489@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc250646489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r250693371
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    substituteInPlace weasyprint/fonts.py \
> +      --subst-var-by libpangoft2-1-0 ${lib.makeLibraryPath [ pango ]}/libpangoft2-1.0.so \
> +      --subst-var-by libfontconfig ${lib.makeLibraryPath [ fontconfig ]}/libfontconfig.so.1
> +
> +    substituteInPlace weasyprint/text.py \
> +      --subst-var-by libgobject-2-0 ${lib.makeLibraryPath [ glib ]}/libgobject-2.0.so \
> +      --subst-var-by libpango-1-0 ${lib.makeLibraryPath [ pango ]}/libpango-1.0.so \
> +      --subst-var-by libpangocairo-1-0 ${lib.makeLibraryPath [ pango ]}/libpangocairo-1.0.so

No, instead of using `substituteInPlace` you can use `substituteAll` inside `patches`. Just search for it and you'll see how it works.
Btw, you can e.g. put `libgobject-2-0 = "${lib.makeLibraryPath [ glib ]}/libgobject-2.0${stdenv.hostPlatform.extensions.sharedLibrary}"` in there.
