From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rxvt-unicode: rewrite plugin system
Date: Sat, 11 Jan 2020 11:55:02 +0000
Message-ID: <77347.rc365517026@nixpkgs.nixlore.dev>
In-Reply-To: <77347.rc365293822@nixpkgs.nixlore.dev>
References: <77347@nixpkgs.nixlore.dev> <77347.rc365293822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77347#discussion_r365517026
X-GitHub-Login: doronbehar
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

Oh right I'm confused, why are there also `plugins`, `perlDeps`, and `extraDeps` if any given derivation which has a file in it's `$out/lib/urxvt/perl/` will pull all of it's needed dependencies if added to `plugins`? It seems overly complicated now.

BTW 1 more thing I've noticed is that `urxvt_bidi`, the plugin I contributed in the past, is generally a normal perl module, the only thing it has relevant for urxvt is just another file that is installed with `postInstall`, see:

https://github.com/rnhmjoj/nixpkgs/blob/16c22b01b5e706cc0e3b5371ae5409977e618ed8/pkgs/applications/misc/rxvt-unicode-plugins/urxvt-bidi/default.nix#L15-L17

Yet in the old plugins configuration system, it needed to be added also to `perlDeps` in addition to `plugins`... I'm just trying to understand what makes it an exception and perhaps we could overcome this. Perhaps putting the external dependency `fribidi` (which was the original trouble maker) to `propagatedBuildInputs` might help?
