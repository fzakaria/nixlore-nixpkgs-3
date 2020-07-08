From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add section on running ad-hoc Perl programs to the nixpkgs manual
Date: Wed, 08 Jul 2020 22:25:06 +0000
Message-ID: <86589.rc451858635@nixpkgs.nixlore.dev>
In-Reply-To: <86589.rc451858071@nixpkgs.nixlore.dev>
References: <86589@nixpkgs.nixlore.dev> <86589.rc451858071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86589#discussion_r451858635
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/perl.xml b/doc/languages-frameworks/perl.xml
> @@ -3,159 +3,185 @@
> [...]
> +   };
> + };
> + </programlisting>
> +   Note the use of <literal>mirror://cpan/</literal>, and the <literal>${name}</literal> in the URL definition to ensure that the name attribute is consistent with the source that we’re actually downloading. Perl packages are made available in <filename>all-packages.nix</filename> through the variable <varname>perlPackages</varname>. For instance, if you have a package that needs <varname>ClassC3</varname>, you would typically write
> + <programlisting>
> + foo = import ../path/to/foo.nix {
> +   inherit stdenv fetchurl ...;
> +   inherit (perlPackages) ClassC3;

Actually we do...

```
foo = perlPackages.callPackage ./path/to/foo.nix {};
```

should fill out:

```
{ ClassC3 }:
# ...
```
