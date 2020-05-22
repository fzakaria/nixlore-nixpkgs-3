From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Fri, 22 May 2020 07:25:47 +0000
Message-ID: <82743.rc429085644@nixpkgs.nixlore.dev>
In-Reply-To: <82743.r416701661@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev> <82743.r416701661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#discussion_r429085644
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/fallback-typing.xml b/nixos/doc/manual/development/fallback-typing.xml
> @@ -0,0 +1,135 @@
> [...]
> +  # foo depends on bar here
> +  config.settings.foo = config.settings.bar;
> +
> +}
> +  </programlisting>
> +  <note>
> +   <para>
> +    While the type <link linkend="types-lazyAttrsOf"><literal>types.lazyAttrsOf</literal></link> can be used to prevent infinite recursion as well, this has some downsides to it, and is not recommended unless the consequences are fully understood.

```suggestion
    You could use the <link linkend="types-lazyAttrsOf"><literal>types.lazyAttrsOf</literal></link> to prevent infinite recursion, but it has only partial support for conditional definitions with <literal>mkIf</literal>.
```
No need to scare the reader.
