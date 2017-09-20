From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Wed, 20 Sep 2017 17:58:38 +0000
Message-ID: <29396.rc140045633@nixpkgs.nixlore.dev>
In-Reply-To: <29396.patch.91ca46f6934c@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev> <29396.patch.91ca46f6934c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#discussion_r140045633
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -1343,37 +1342,62 @@ someVar=$(stripHash $name)
> [...]
> +      <para>
> +        CC Wrapper wraps a C toolchain for a bunch of miscellaneous purposes.
> +        Specifically, a C compiler (GCC or Clang), Binutils (or the CCTools + binutils mashup when targetting Darwin), and a C standard library (glibc or Darwin's libSystem, just for the dynamic loader) are all fed in, and dependency finding, hardening (see below), and purity checks for each are handled by Binutils Wrapper.
> +        Packages typically depend on CC Wrapper, which in turn (at run time) depends on Binutils Wrapper.
> +      </para>
> +      <para>
> +        Dependency finding is undoubtedly the main task of CC Wrapper.
> +        This works just like Binutils Wrapper, except the any <filename>include</filename> subdirectory of any relevant dependency is added to <envar>NIX_CFLAGS_COMPILE</envar>.

"the" should be "that"
