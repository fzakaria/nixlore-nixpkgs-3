From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Doc clean up
Date: Mon, 19 Nov 2018 19:13:49 +0000
Message-ID: <50674.rc234746403@nixpkgs.nixlore.dev>
In-Reply-To: <50674.rc234635547@nixpkgs.nixlore.dev>
References: <50674@nixpkgs.nixlore.dev> <50674.rc234635547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50674#discussion_r234746403
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -6,17 +6,17 @@
> [...]
> -   cross-compiling.
> +   "Cross-compilation" means compiling a program on one machine for another type
> +   of machine. For example, a typical use of cross-compilation is to compile
> +   programs for embedded devices. These devices often don't have the computing
> +   power and memory to compile their own programs. One might think that
> +   cross-compilation is a fairly niche concern. However, there are significant
> +   advantages to rigorously distinguishing between build-time and run-time
> +   environments! This applies even when one is developing and deploying on the

Since this is an intro, I was going to leave the specifics out. We can put it somewhere else though. Basically:

- Make sure nativeBuildInputs don't end up in the package they built (via disallowedReferences)
  - In addition we can avoid patching shebangs of things that shouldn't actually be needed at runtime.
- Make sure a package doesn't use buildInputs at build time (via PATH & HOST_PATH separation)
- With #48803, we can also use cross infrastructure to only override packages that are being built - not what is used to build them. This can be useful for lots of things. For instance, I want to use x version of bash with a package but don't want to rebuild my entire stdenv.
