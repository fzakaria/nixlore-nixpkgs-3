From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: describe pname
Date: Sun, 16 Jun 2019 18:23:20 +0000
Message-ID: <63196.rc294095040@nixpkgs.nixlore.dev>
In-Reply-To: <63196.patch.eebd61c4e1be@nixpkgs.nixlore.dev>
References: <63196@nixpkgs.nixlore.dev> <63196.patch.eebd61c4e1be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63196#discussion_r294095040
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -31,9 +31,28 @@ stdenv.mkDerivation {
> [...]
> +   will automatically set <varname>name</varname> to
> +   <literal>"${pname}-${version}"</literal> by default. Since
> +   <link xlink:href="https://github.com/NixOS/rfcs/pull/35">RFC 0035</link>,
> +   this is preferred for packages in Nixpkgs, as it allows us to reuse the
> +   version easily:
> +<programlisting>
> +stdenv.mkDerivation rec {
> +  name = "libfoo";

Shouldn't this be `pname`?
