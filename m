From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Thu, 24 Jan 2019 17:12:48 +0000
Message-ID: <54425.rc250698562@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc250646489@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc250646489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r250698562
X-GitHub-Login: eadwu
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

Oh, I only knew about the `substituteAll` as a function `substituteAll inFile outFile` from nixpkgs/manual, and turns out there is a equivalent of `makeLibraryPath` for one package, `getLib`, so I'll change that to.
