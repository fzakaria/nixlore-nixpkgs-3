From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Consolidate platform configurations (used for crossSystem)
Date: Thu, 25 May 2017 02:28:02 +0000
Message-ID: <26037.rc118406878@nixpkgs.nixlore.dev>
In-Reply-To: <26037.rc118174710@nixpkgs.nixlore.dev>
References: <26037@nixpkgs.nixlore.dev> <26037.rc118174710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26037#discussion_r118406878
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -184,12 +204,28 @@
> [...]
> +    As mentioned above, <literal>lib.systems.examples</literal> has some ones which are used in practice.
> +    You can use them pro grammatically, or on the command line like <command>nix-build &lt;nixpkgs&gt; --arg crossSystem '(import &lt;nixpkgs/lib&gt;).systems.examples.fooBarBaz'</command>.
>    </para>
>    <para>
> +    While one is free to pass both parameters in full, there's lot of logic to fill in missing fields.
> +    As discussed in the previous section, only one of <varname>system</varname>, <varname>config</varname>, and <varname>parsed</varname> is needed to infer the other too.
> +    Additionally, <varname>libc</varname> will be inferred from <varname>parse</varname>.
> +    Finally, there is also <emphasis>impure</emphasis> inference of <literal>localSystem.system</literal> based on the platform evaluation occurs.

"inference" without "an" is correct as its a "noun of action", but this is obscure. "Finally blah blah blah is also *impure* inferred from the platform where evaluation occurs" is better.
