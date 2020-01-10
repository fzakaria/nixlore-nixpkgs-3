From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rxvt-unicode: rewrite plugin system
Date: Fri, 10 Jan 2020 19:51:33 +0000
Message-ID: <77347.rc365403941@nixpkgs.nixlore.dev>
In-Reply-To: <77347.rc365293822@nixpkgs.nixlore.dev>
References: <77347@nixpkgs.nixlore.dev> <77347.rc365293822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77347#discussion_r365403941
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

If a plugin is perl module simply adding it to the `plugins` should just work because its closure already contains all the dependencies.
`perlDeps` is meant to add some perl modules you may need if you are testing/working on a custom plugin (not installed but somewhere in ~)
