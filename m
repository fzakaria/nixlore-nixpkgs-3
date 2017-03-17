From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: how to mkDerivation with no srcs
Date: Fri, 17 Mar 2017 12:59:16 +0000
Message-ID: <23971.rc106643953@nixpkgs.nixlore.dev>
In-Reply-To: <23971.rc106643488@nixpkgs.nixlore.dev>
References: <23971@nixpkgs.nixlore.dev> <23971.rc106643488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23971#discussion_r106643953
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -457,7 +457,10 @@ Additional file types can be supported by setting the
>    <varlistentry>
>      <term><varname>srcs</varname> / <varname>src</varname></term>
>      <listitem><para>The list of source files or directories to be
> -    unpacked or copied.  One of these must be set.</para></listitem>
> +    unpacked or copied.  One of these must be set. To make a
> +    derivation with no sources, you can avoid this requirement by
> +    setting <literal>unpackPhase = "true";</literal> to replace the
> +    default unpack phase with a noop.</para></listitem>

Yes, that's the usual approach if you want to get rid of *all* phases.
