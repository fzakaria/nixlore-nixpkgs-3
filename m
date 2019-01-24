From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Thu, 24 Jan 2019 15:20:43 +0000
Message-ID: <54425.rc250648189@nixpkgs.nixlore.dev>
In-Reply-To: <54425.r196082928@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.r196082928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r250648189
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  patches = [
> +    ./ld-library-path.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace weasyprint/fonts.py \
> +      --subst-var-by libpangoft2-1-0 ${lib.makeLibraryPath [ pango ]}/libpangoft2-1.0.so \

```suggestion
      --subst-var-by libpangoft2-1-0 ${lib.makeLibraryPath [ pango ]}/libpangoft2-1.0.${stdenv.hostPlatform.extensions.sharedLibrary} \
```
Not sure about the advantage of using `makeLibraryPath`.
