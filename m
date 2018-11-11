From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use RFC 2119 convention to describe package naming convention
Date: Sun, 11 Nov 2018 09:40:09 +0000
Message-ID: <26513.rc232480755@nixpkgs.nixlore.dev>
In-Reply-To: <26513.patch.febadf8ddb40@nixpkgs.nixlore.dev>
References: <26513@nixpkgs.nixlore.dev> <26513.patch.febadf8ddb40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26513#discussion_r232480755
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/coding-conventions.xml b/doc/coding-conventions.xml
> @@ -191,6 +191,18 @@ args.stdenv.mkDerivation (args // {
> [...]
> +    <emphasis>must</emphasis>, <emphasis>must not</emphasis>,
> +    <emphasis>required</emphasis>,
> +    <emphasis>shall</emphasis>, <emphasis>shall not</emphasis>,
> +    <emphasis>should</emphasis>, <emphasis>should not</emphasis>,
> +    <emphasis>recommended</emphasis>, <emphasis>may</emphasis>,
> +    and <emphasis>optional</emphasis> in this section
> +    are to be interpreted as described in
> +    <link xlink:href="https://tools.ietf.org/rfc/rfc2119.txt">RFC 2119</link>.

Tiny nitpick suggestions:
```suggestion
    <link xlink:href="https://tools.ietf.org/html/rfc2119">RFC 2119</link>.
    Only <emphasis>emphasized</emphasis> words are to be interpreted in this way.
```
The new sentence is from [RFC 8174](https://tools.ietf.org/html/rfc8174), as it's typical to sneak some of these words into text without meaning to have that strict interpretation.  Using html links to IETF RFCs makes it a little easier to e.g. notice that it's been updated upstream (like in this case).
