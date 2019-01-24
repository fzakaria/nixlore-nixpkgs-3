From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Thu, 24 Jan 2019 15:17:57 +0000
Message-ID: <54425.rc250647003@nixpkgs.nixlore.dev>
In-Reply-To: <54425.r196082928@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.r196082928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r250647003
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/ld-library-path.patch b/pkgs/development/python-modules/weasyprint/ld-library-path.patch
> @@ -0,0 +1,36 @@
> [...]
> +     return ffi.dlopen(names[0])  # pragma: no cover
> + 
> + 
> +-gobject = dlopen(ffi, 'gobject-2.0', 'libgobject-2.0-0', 'libgobject-2.0.so',
> ++gobject = dlopen(ffi, 'gobject-2.0', 'libgobject-2.0-0', '@libgobject-2-0@', # noqa: E261,E501
> +                  'libgobject-2.0.dylib')
> +-pango = dlopen(ffi, 'pango-1.0', 'libpango-1.0-0', 'libpango-1.0.so',
> ++pango = dlopen(ffi, 'pango-1.0', 'libpango-1.0-0', '@libpango-1-0@', # noqa: E261,E501

```suggestion
+pango = dlopen(ffi, '@libpango-1-0@') # noqa: E261,E501
```
No need to have multiple options if we already know the one.
