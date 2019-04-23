From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: 1.60.0 -> 1.60.1
Date: Tue, 23 Apr 2019 19:12:10 +0000
Message-ID: <59406.rc277830388@nixpkgs.nixlore.dev>
In-Reply-To: <59406.patch.806017ef1d43@nixpkgs.nixlore.dev>
References: <59406@nixpkgs.nixlore.dev> <59406.patch.806017ef1d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59406#discussion_r277830388
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch b/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch
> @@ -66,21 +66,33 @@
> [...]
> +-        return list(map(sanitize_shlib_path, shlibs))
> ++        fallback_libpath = options.fallback_libpath or "";
> ++        return list(map(lambda p: os.path.join(fallback_libpath, p), map(sanitize_shlib_path, shlibs)))
>   
>   
> --def resolve_from_ldd_output(libraries, output, basename=False):
> -+def resolve_from_ldd_output(libraries, output, basename=False, fallback_libpath=""):
> + def sanitize_shlib_path(lib):

So it might be better to pass `fallback_libpath` here and let the function return the sanitizer function, that way we could unit test the fallback libpath, though probably not a big deal. Any thoughts @jtojnar
