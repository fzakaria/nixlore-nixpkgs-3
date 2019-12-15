From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Sun, 15 Dec 2019 14:59:21 +0000
Message-ID: <75031.rc357984458@nixpkgs.nixlore.dev>
In-Reply-To: <75031.patch.eec83d41e3e7@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev> <75031.patch.eec83d41e3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#discussion_r357984458
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.xml b/nixos/doc/manual/development/option-types.xml
> @@ -259,12 +259,39 @@
> [...]
> +         <itemizedlist>
> +           <listitem><para>
> +             <replaceable>modules</replaceable>
> +              A list of modules to use by default for this submodule type. This gets combined with all option definitions to build the final list of modules that will be included.
> +           </para></listitem>
> +           <listitem><para>
> +             <replaceable>specialArgs</replaceable>
> +             An attribute set of extra arguments that get passed to the module functions. For most arguments, the option <literal>_module.args</literal> should be used instead, since it allows overriding. <replaceable>specialArgs</replaceable> should only be used for arguments that can&apos;t go through the module fixed-point, because of infinite recursion or other problems. A good use-case example is overriding the <varname>lib</varname> argument that gets passed to all modules, because <varname>lib</varname> itself is used to define <literal>_module.args</literal>, which makes using <literal>_module.args</literal> impossible.

```suggestion
             An attribute set of extra arguments that gets passed to the module functions. For most arguments, the option <literal>_module.args</literal> should be used instead, since it allows overriding. <replaceable>specialArgs</replaceable> should only be used for arguments that can&apos;t go through the module fixed-point, because of infinite recursion or other problems. An example is overriding the <varname>lib</varname> argument, because <varname>lib</varname> itself is used to define <literal>_module.args</literal>, which makes using <literal>_module.args</literal> impossible.
```
