From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Consolidate platform configurations (used for crossSystem)
Date: Wed, 24 May 2017 06:45:01 +0000
Message-ID: <26037.rc118173609@nixpkgs.nixlore.dev>
In-Reply-To: <26037.patch.20e756a0936f@nixpkgs.nixlore.dev>
References: <26037@nixpkgs.nixlore.dev> <26037.patch.20e756a0936f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26037#discussion_r118173609
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -184,12 +204,28 @@
> [...]
> +    or also with <varname>crossSystem</varname>, in which case packages run on the latter, but all building happens on the former.
> +    Both parameters take the same schema as the 3 (build, host, and target) platforms defined in the previous section.
> +    As mentioned above, <literal>lib.systems.examples</literal> has some ones which are used in practice.
> +    You can use them pro grammatically, or on the command line like <command>nix-build &lt;nixpkgs&gt; --arg crossSystem '(import &lt;nixpkgs/lib&gt;).systems.examples.fooBarBaz'</command>.
>    </para>
>    <para>
> +    While one is free to pass both parameters in full, there's lot of logic to fill in missing fields.
> +    As discussed in the previous section, only one of <varname>system</varname>, <varname>config</varname>, and <varname>parsed</varname> is needed to infer the other too.

s/too/two/
