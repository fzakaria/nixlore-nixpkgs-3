From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes doc auto-formatting oopsies
Date: Fri, 01 Jun 2018 13:54:35 +0000
Message-ID: <41342.rc192403301@nixpkgs.nixlore.dev>
In-Reply-To: <41342.rc192398381@nixpkgs.nixlore.dev>
References: <41342@nixpkgs.nixlore.dev> <41342.rc192398381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41342#discussion_r192403301
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/coding-conventions.xml b/doc/coding-conventions.xml
> @@ -653,15 +727,19 @@ args.stdenv.mkDerivation (args // {
> [...]
>      <varlistentry>
> -     <term>Else:</term>
> +     <term>
> +      Else:
> +     </term>
>       <listitem>
>        <para>
>         <filename>misc</filename>

That if they are or aren't should be fixed in another PR :).

Though, it seems right in how it may be abusing the `variablelist` for its appearance instead of its meaning. Except `variablelist` *could* be more apt if instead of presenting it as a list of choices, it was more a description of the categories.

[`variablelist` from TDG](https://tdg.docbook.org/tdg/5.2/variablelist.html):

>  A list in which each entry is composed of a set of one or more terms and an associated description.

Doesn't make me think it's "programming" variables only. Looks like it's a catchall "term / definition" list. And it does look like `term` is the only node in there that isn't the definition.

So (while this may be wrong WRT valid docbook) this may be turned outside in this way:
```
        <term>
          <filename>development/interpreters</filename>        </term>
        <listitem>
         <para>
         If it’s an <emphasis>interpreter</emphasis>.
         (e.g. <filename>guile</filename>)
         </para>
        </listitem>
```
