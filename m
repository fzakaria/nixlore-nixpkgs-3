From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Make `overrideScope` take arguments in the conventional order for 18.09
Date: Sun, 23 Sep 2018 18:29:33 +0000
Message-ID: <47239.rc219707283@nixpkgs.nixlore.dev>
In-Reply-To: <47239.patch.658a3b903c3e@nixpkgs.nixlore.dev>
References: <47239@nixpkgs.nixlore.dev> <47239.patch.658a3b903c3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47239#discussion_r219707283
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
> @@ -247,6 +247,15 @@ $ nix-instantiate -E '(import &lt;nixpkgsunstable&gt; {}).gitFull'
> [...]
>     </listitem>
> +   <listitem>
> +    <para>
> +      <literal>lib.customization.makeScope</literal> binds a <varname>callPackage</varname> which in turn binds an <varname>overrideScipe</varname>.
> +      That <varname>overrideScope</varname> now takes a function with parameters in the opposite order: <literal>self: super: { … }</literal> now whereas it was <literal>super: self: { … }</literal> before.
> +      This brings makes it consistent with everything else related to <literal>super: self: { … }</literal> overrides, including even the other more common implementations of <varname>overrideScope</varname> used in the Haskell infrastructure and other language-specific infrastructures.
> +      The most prominant uses of <varname>makeScope</varname> today include <varname>emacsPackagesNg</varname>, <varname>q5*</varname>, and most desktop enironments' package sets such as <varname>gnome3</varname>, KDE and <varname>plasma5</varname>, <varname>xfce4-13</varname>, and <varname>deepin</varname>.
> +      If you use any of these package sets and experience problems, please check your local configuration for any overrides / overlays and make sure they are now in the conventional <literal>self: super: { … }</literal> form.

1. some line-breaks would be nice
2. this buries the most important user-facing change under quite a lot of technical bits that aren't relevant to the user trying to fix their system. Ideally we'd swap it: call out exactly who is impacted in the first few words, then how to fix it, then the technical why details.
