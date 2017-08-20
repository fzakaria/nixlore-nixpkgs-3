From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Describe CC Wrapper in more detail
Date: Sun, 20 Aug 2017 17:23:35 +0000
Message-ID: <28381.rc134121461@nixpkgs.nixlore.dev>
In-Reply-To: <28381.rc134087265@nixpkgs.nixlore.dev>
References: <28381@nixpkgs.nixlore.dev> <28381.rc134087265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28381#discussion_r134121461
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -1342,12 +1343,34 @@ someVar=$(stripHash $name)
> [...]
> +        They are defined to just be the base name of the tools, under the assumption that CC Wrapper's binaries will be on the path.
> +        Firstly, this helps poorly-written packages, e.g. ones that look for just <command>gcc</command> when <envar>CC</envar> isn't defined yet <command>clang</command> is to be used.
> +        Secondly, this helps packages not get confused when cross-compiling, in which case multiple CC wrappers may be simultaneous in use (targeting different platforms).
> +        <envar>BUILD_</envar>- and <envar>TARGET_</envar>-prefixed versions of the normal environment variable are defined for the additional CC Wrappers, properly disambiguating them.
> +      </para>
> +      <para>
> +        A problem with this final task is that CC Wrapper is honest and defines <envar>LD</envar> as ld.
> +        Man packages, however, firstly use the C compiler for linking, secondly use <envar>LD</envar> anyways, defining it as the C compiler, and thirdly, only so define <envar>LD</envar> when it is undefined as a fallback.

Most packages + Man pages = this? 😀
