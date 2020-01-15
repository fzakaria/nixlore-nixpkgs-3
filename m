From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rxvt-unicode: rewrite plugin system
Date: Wed, 15 Jan 2020 09:15:01 +0000
Message-ID: <77347.rc366764329@nixpkgs.nixlore.dev>
In-Reply-To: <77347.rc365293822@nixpkgs.nixlore.dev>
References: <77347@nixpkgs.nixlore.dev> <77347.rc365293822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77347#discussion_r366764329
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/urxvt.xml b/doc/builders/packages/urxvt.xml
> @@ -0,0 +1,90 @@
> [...]
> +  </para>
> +
> +  <para>
> +    In addition to <literal>plugins</literal> the options
> +    <literal>extraDeps</literal> and <literal>perlDeps</literal> can be used
> +    to install extra packages. This is a handy way to provide dependencies to
> +    your custom perl plugins or install some tools needed by a script.
> +    <programlisting>rxvt-unicode.override { configure = { availablePlugins, ... }: {

> Oh right I'm confused, why are there also plugins, perlDeps, and extraDeps if any given derivation which has a file in it's $out/lib/urxvt/perl/ will pull all of it's needed dependencies if added to plugins? It seems overly complicated now.

I've rephrased the explanation I give in the manual and added two examples. I hope it's clear now. The idea is basically:

* `plugins`: to add urxvt plugins
* `extraDeps`: to add any kind of package that it's not specifically a plugin to the wrapper
* `perlDeps`: to add Perl packages/modules so that you can use them in your plugins, which are not packaged in nixpkgs but are in `~/.urxvt/ext`

> BTW 1 more thing I've noticed is that urxvt_bidi

What's special about `urxvt_bidi` is that it's a Perl package (you built it with `buildPerlPackage`) and that it needs to be added to the `PERL5LIB` path. Other plugins are simple Perl scripts that urxvt looks for in the `URXVT_PERL_LIB` path.
