From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlfuse: 2.7-3 -> 2.7.1cvs5
Date: Thu, 21 Sep 2017 11:41:44 +0000
Message-ID: <29606.rc140217651@nixpkgs.nixlore.dev>
In-Reply-To: <29606.rc140090800@nixpkgs.nixlore.dev>
References: <29606@nixpkgs.nixlore.dev> <29606.rc140090800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29606#discussion_r140217651
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlfuse/default.nix b/pkgs/development/ocaml-modules/ocamlfuse/default.nix
> @@ -1,12 +1,13 @@
>  { stdenv, fetchFromGitHub, ocaml, camlidl, fuse, findlib }:
>  
>  stdenv.mkDerivation rec {
> -  name = "ocamlfuse-2.7-3";
> +  name = "ocamlfuse-${version}";
> +  version = "2.7.1_cvs5";

According to the manual it is:
```xml
  <varlistentry><term><function>builtins.parseDrvName</function>
  <replaceable>s</replaceable></term>
    <listitem><para>Split the string <replaceable>s</replaceable> into
    a package name and version.  The package name is everything up to
    but not including the first dash followed by a digit, and the
    version is everything following that dash.  The result is returned
    in a set <literal>{ name, version }</literal>.  Thus,
    <literal>builtins.parseDrvName "nix-0.12pre12876"</literal>
    returns <literal>{ name = "nix"; version = "0.12pre12876";
    }</literal>.</para></listitem>
  </varlistentry>
```
