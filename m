From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Sat, 02 Dec 2017 19:25:18 +0000
Message-ID: <29396.rc154504417@nixpkgs.nixlore.dev>
In-Reply-To: <29396.patch.91ca46f6934c@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev> <29396.patch.91ca46f6934c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#discussion_r154504417
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -1351,36 +1351,64 @@ someVar=$(stripHash $name)
> [...]
>          A final task of the setup hook is defining a number of standard environment variables to tell build systems which executables full-fill which purpose.
> -        They are defined to just be the base name of the tools, under the assumption that CC Wrapper's binaries will be on the path.
> +        They are defined to just be the base name of the tools, under the assumption that Bintools Wrapper's binaries will be on the path.
>          Firstly, this helps poorly-written packages, e.g. ones that look for just <command>gcc</command> when <envar>CC</envar> isn't defined yet <command>clang</command> is to be used.
> -        Secondly, this helps packages not get confused when cross-compiling, in which case multiple CC wrappers may be simultaneous in use (targeting different platforms).
> -        <envar>BUILD_</envar>- and <envar>TARGET_</envar>-prefixed versions of the normal environment variable are defined for the additional CC Wrappers, properly disambiguating them.
> +        Secondly, this helps packages not get confused when cross-compiling, in which case multiple Bintools Wrappers may simultaneously be in use.
> +        <footnote><para>Each wrapper targets a single platform, so if binaries for multiple platforms are needed, multiple wrappers are needed must be used.</para></footnote>

Nitpick: typo "are needed must be used".
