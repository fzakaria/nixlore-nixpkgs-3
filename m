From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Tue, 18 Jul 2017 00:17:10 +0000
Message-ID: <26805.rc127857749@nixpkgs.nixlore.dev>
In-Reply-To: <26805.patch.edfe42f3bab5@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.patch.edfe42f3bab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r127857749
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -179,68 +179,180 @@ genericBuild
> [...]
> +     <listitem>
> +       <para>
> +         A list of dependencies whose host and target platforms are the new derivation's build platform.
> +         This means a <literal>-2</literal> offset from the new derivation's platforms.
> +         They are programs/libraries used at build time that furthermore produce programs/libraries also used at build time.
> +         If dependency doesn't care about the target platform (i.e. isn't a compiler or similar tool), put it in <varname>nativeBuildInputs</varname>instead.
> +         The most common use for this <literal>buildPackages.stdenv.cc</literal>, the default C compiler for this role.
> +         That example crops up more that one might think in old commonly used C libraries.

-> more than
