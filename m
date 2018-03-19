From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobjectIntrospection: fix incorrect GIR shared library paths
Date: Mon, 19 Mar 2018 17:55:11 +0000
Message-ID: <37381.rc175529348@nixpkgs.nixlore.dev>
In-Reply-To: <37381.rc175522345@nixpkgs.nixlore.dev>
References: <37381@nixpkgs.nixlore.dev> <37381.rc175522345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37381#discussion_r175529348
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch b/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch
> @@ -53,57 +51,50 @@ index 89ec193..54f1d2e 100755
> [...]
>                       del patterns[library]
>  -                    shlibs.append(m.group(1))
> -+                    match = m.group(1)
> -+                    if not match.startswith('/') \
> -+                       and len(options.fallback_libpath) > 0:
> -+                        match = os.path.join(options.fallback_libpath, match)
> -+                    shlibs.append(match)
> ++                    shlibs.append(os.path.join(options.fallback_libpath, m.group(1)))

> If a component is an absolute path, all previous components are thrown away and joining continues from the absolute path component.

https://docs.python.org/3/library/os.path.html#os.path.join
