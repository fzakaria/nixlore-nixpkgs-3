From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rxvt-unicode: rewrite plugin system
Date: Fri, 10 Jan 2020 15:34:02 +0000
Message-ID: <77347.rc365291376@nixpkgs.nixlore.dev>
In-Reply-To: <77347.patch.ef9a029700ba@nixpkgs.nixlore.dev>
References: <77347@nixpkgs.nixlore.dev> <77347.patch.ef9a029700ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77347#discussion_r365291376
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/urxvt.xml b/doc/builders/packages/urxvt.xml
> @@ -0,0 +1,90 @@
> [...]
> +  <para>
> +   In <literal>nixpkgs</literal>, urxvt is provided by the package
> +   <literal>rxvt-unicode</literal>. It can be configured to include your choice
> +   of plugins, reducing its closure size from the default configuration which
> +   includes all available plugins. To make use of this functionality, use an
> +   overlay or directly install an expression that overrides its configuration
> +   such as
> +   <programlisting>rxvt-unicode.override { configure = { availablePlugins, ... }: {

I'm not sure I'm totally fond of this type of override. Why not go with the usual `with<Plugin>` scheme? I.e `withVtwheel` or `withResizefont`?
