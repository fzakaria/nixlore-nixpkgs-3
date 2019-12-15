From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Sun, 15 Dec 2019 14:40:52 +0000
Message-ID: <75031.rc357983234@nixpkgs.nixlore.dev>
In-Reply-To: <75031.patch.eec83d41e3e7@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev> <75031.patch.eec83d41e3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#discussion_r357983234
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.xml b/nixos/doc/manual/development/option-types.xml
> @@ -259,12 +259,39 @@
> [...]
> +             An attribute set of extra arguments that get passed to the module functions. For most arguments, the option <literal>_module.args</literal> should be used instead, since it allows overriding. <replaceable>specialArgs</replaceable> should only be used for arguments that can&apos;t go through the module fixed-point, because of infinite recursion or other problems. A good use-case example is overriding the <varname>lib</varname> argument that gets passed to all modules, because <varname>lib</varname> itself is used to define <literal>_module.args</literal>, which makes using <literal>_module.args</literal> impossible.
> +           </para></listitem>
> +           <listitem><para>
> +             <replaceable>configDefault</replaceable>
> +             Whether definitions of this type should default to the <literal>config</literal> section of a module (see <xref linkend='ex-module-syntax'/>) if it is an attribute set. Enabling this only has a benefit when the submodule defines an option named <literal>config</literal> or <literal>options</literal>. In such a case it would allow the option to be set with <literal>the-submodule.config = "value"</literal> instead of requiring <literal>the-submodule.config.config = "value"</literal>. This is because only when modules <emphasis>don&apos;t</emphasis> set the <literal>config</literal> or <literal>options</literal> keys, all keys are interpreted as option definitions in the <literal>config</literal> section. Enabling this option explicitly puts all definitions in the <literal>config</literal> section.
> +           </para>
> +           <para>
> +             This option defaults to <literal>false</literal> because enabling it makes declaring non-<literal>config</literal> module sections difficult.

No need to defend the default. Just state the alternative. They'll understand that it's inconvenient or non-obvious. I suppose they'd have to wrap their module in a function? `{...}: { config = ...; options = ...; imports = ...; }`
