From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] *-wrapper; Switch from `infixSalt` to `suffixSalt`
Date: Tue, 12 May 2020 16:06:07 +0000
Message-ID: <86166.rc423854688@nixpkgs.nixlore.dev>
In-Reply-To: <86166.patch.1ac539858991@nixpkgs.nixlore.dev>
References: <86166@nixpkgs.nixlore.dev> <86166.patch.1ac539858991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86166#discussion_r423854688
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -367,6 +367,12 @@ php.override {
>       The default output of <literal>buildGoPackage</literal> is now <literal>$out</literal> instead of <literal>$bin</literal>.
>     </para>
>     </listitem>
> +   <listitem>
> +   <para>
> +     The cc- and binutils-wrapper's "infix salt" and <literal>_BUILD_</literal> and <literal>_TARGET_</literal> user infixes have been replaced with with a "suffix salt" and suffixes and <literal>_FOR_BUILD</literal> and <literal>_FOR_TARGET</literal>.
> +      This matches the autotools convention for env vars which standard for these things, making interfacing with other tools easier.

In particular I am about to write a pkg-config wrapper for #86077
