From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add some documentation for texlive
Date: Sat, 30 Nov 2019 21:02:54 +0000
Message-ID: <74519.rc352304328@nixpkgs.nixlore.dev>
In-Reply-To: <74519.patch.fcc32589b363@nixpkgs.nixlore.dev>
References: <74519@nixpkgs.nixlore.dev> <74519.patch.fcc32589b363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74519#discussion_r352304328
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/texlive.xml b/doc/languages-frameworks/texlive.xml
> @@ -59,6 +59,27 @@ nix-repl> texlive.collection-<TAB>
> [...]
> 
> + <section xml:id="sec-language-texlive-custom-packages">
> +  <title>Custom packages</title>
> +  <para>
> +    You may find that you need to add your own package to the combination. This is currently not handled in a user-friendly way by the combine function. Here is a hackish way to do it, as an example:
> +<programlisting>
> +let
> +  customDerivation = runCommand "customDerivation" {

I suppose a typical derivation in nixpkgs would use `stdenvNoCC.mkDerivation` to unpack downloaded archive and copy files to the output. Let's not suggest use of `runCommand` here.
