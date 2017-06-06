From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Unwrap Qt 5 packages
Date: Tue, 06 Jun 2017 07:28:05 +0000
Message-ID: <26336.rc120282294@nixpkgs.nixlore.dev>
In-Reply-To: <26336.patch.ce28d8947d3e@nixpkgs.nixlore.dev>
References: <26336@nixpkgs.nixlore.dev> <26336.patch.ce28d8947d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26336#discussion_r120282294
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.xml b/doc/languages-frameworks/qt.xml
> @@ -20,13 +20,13 @@
> [...]
> +<para>Qt applications often have many runtime dependencies. In Nixpkgs, these dependencies will be installed automatically when the package is added to an environment with <literal>nix-env</literal> or declaratively using NixOS. Unfortunately, there is no way to ensure these runtime dependencies are available until the package is installed. It is very unlikely that a Qt application will run correctly before it is installed. In particular, we do not expect Qt applications to work if invoked from an absolute path in the Nix store or if run from <literal>nix-shell</literal>.</para>
> 
>  </section>
> 
>  <section xml:id="ssec-qt-kde"><title>KDE</title>
> 
> -<para>The KDE Frameworks are a set of libraries for Qt 5 which form the basis of the Plasma desktop environment and the KDE Applications suite. Packaging a Frameworks-based library does not require any steps beyond those described above for general Qt-based libraries. Frameworks-based applications should not use <literal>makeQtWrapper</literal>; instead, use <literal>kdeWrapper</literal> to create the necessary wrappers: <literal>kdeWrapper { unwrapped = <replaceable>expr</replaceable>; targets = <replaceable>exes</replaceable>; }</literal>, where <replaceable>expr</replaceable> is the un-wrapped package expression and <replaceable>exes</replaceable> is a list of strings giving the relative paths to programs in the package which should be wrapped.</para>
> +<para>The KDE Frameworks are a set of libraries for Qt 5 which form the basis of the Plasma desktop environment and the KDE Applications suite. Packaging a Frameworks-based package does not require any steps beyond those described above for general Qt-based packages.</para>

The manual should also mention, that the result of `nix-build` cannot be directly called
and suggest that `nix-shell -p <command>` can be used as an alternative.
