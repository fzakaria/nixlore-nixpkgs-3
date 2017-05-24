From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Consolidate platform configurations (used for crossSystem)
Date: Wed, 24 May 2017 17:36:29 +0000
Message-ID: <26037.rc118316984@nixpkgs.nixlore.dev>
In-Reply-To: <26037.rc118174065@nixpkgs.nixlore.dev>
References: <26037@nixpkgs.nixlore.dev> <26037.rc118174065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26037#discussion_r118316984
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -118,8 +119,27 @@
> [...]
> +      </varlistentry>
> +      <varlistentry>
> +        <term><varname>libc</varname></term>
> +        <listitem>
> +          <para>
> +            This is a string identifying the standard C library used.
> +            Valid identifiers include "glibc" for GNU libc, "libsystem" for Darwin's Libsystem, and "uclibc" for µClibc.
> +            It should probably be refactored to use the module system, like <varname>parse</varname>.

You mean derivation itself instead of something indirect? That would be nice, but is a bit cyclic as the choice here effect how the derivations are evalled to begin with! Down the road I'd like to think of a general solution for forcing things like the default c compiler, default libc, etc to specific derivations.

Put differently, parts of stdenv should be built in the same stage, not previous stage, so things should be refactored to reflect that. (The very idea of a single standard environment derivation might be too monolithic too.)
