From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Consolidate platform configurations (used for crossSystem)
Date: Wed, 24 May 2017 06:48:36 +0000
Message-ID: <26037.rc118174065@nixpkgs.nixlore.dev>
In-Reply-To: <26037.patch.20e756a0936f@nixpkgs.nixlore.dev>
References: <26037@nixpkgs.nixlore.dev> <26037.patch.20e756a0936f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26037#discussion_r118174065
X-GitHub-Login: matthewbauer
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

Side note: eventually it would be cool if you could just do "pkgs.glibc" and everything would just work
