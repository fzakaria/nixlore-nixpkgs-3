From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Sun, 11 Nov 2018 13:10:28 +0000
Message-ID: <44439.rc232487399@nixpkgs.nixlore.dev>
In-Reply-To: <44439.patch.02e1f00ffdd0@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev> <44439.patch.02e1f00ffdd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#discussion_r232487399
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/meta.xml b/doc/meta.xml
> @@ -250,6 +250,61 @@ meta.platforms = stdenv.lib.platforms.linux;
> [...]
> +     <varname>tests</varname>
> +    </term>
> +    <listitem>
> +     <para>
> +      An attribute set with as values tests. A test is a derivation, which
> +      builds successfully when the test passes, and fails to build otherwise. A
> +      derivation that is a test requires some <literal>meta</literal> elements
> +      to be defined: <literal>needsVMSupport</literal> (automatically filled-in

This should probably not be created, since this is already covered by the requiredFeatures of the derivation.
