From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gem-config: add ruby-vips
Date: Thu, 31 Jan 2019 10:48:35 +0000
Message-ID: <54979.rc252618046@nixpkgs.nixlore.dev>
In-Reply-To: <54979.patch.58f6729e565a@nixpkgs.nixlore.dev>
References: <54979@nixpkgs.nixlore.dev> <54979.patch.58f6729e565a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54979#discussion_r252618046
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -346,6 +346,22 @@ in
> [...]
> +      substituteInPlace lib/vips.rb \
> +        --replace "glib-2.0" "${glib.out}/lib/libglib-2.0${stdenv.hostPlatform.extensions.sharedLibrary}"
> +
> +      substituteInPlace lib/vips.rb \
> +        --replace "gobject-2.0" "${glib.out}/lib/libgobject-2.0${stdenv.hostPlatform.extensions.sharedLibrary}"
> +
> +      substituteInPlace lib/vips.rb \
> +        --replace "vips_libname = 'vips'" "vips_libname = '${vips.out}/lib/libvips${stdenv.hostPlatform.extensions.sharedLibrary}'"

```suggestion
        --replace "vips_libname = 'vips'" "vips_libname = '${vips}/lib/libvips${stdenv.targetPlatform.extensions.sharedLibrary}'"
```
