From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix tiny typo
Date: Mon, 15 Oct 2018 19:31:15 +0000
Message-ID: <48477.rc225288847@nixpkgs.nixlore.dev>
In-Reply-To: <48477.rc225282210@nixpkgs.nixlore.dev>
References: <48477@nixpkgs.nixlore.dev> <48477.rc225282210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48477#discussion_r225288847
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/overrides.xml b/doc/functions/overrides.xml
> @@ -86,11 +86,11 @@ helloWithDebug = pkgs.hello.overrideAttrs (oldAttrs: rec {
> [...]
>      preferred in (almost) all cases to <varname>overrideDerivation</varname>,
> -    i.e. to allow using <varname>sdenv.mkDerivation</varname> to process input
> +    i.e. to allow using <varname>stdenv.mkDerivation</varname> to process input
>      arguments, as well as the fact that it is easier to use (you can use the
>      same attribute names you see in your Nix code, instead of the ones
>      generated (e.g. <varname>buildInputs</varname> vs
> -    <varname>nativeBuildInputs</varname>, and involves less typing.
> +    <varname>nativeBuildInputs</varname>), and it involves less typing).

I think the PR is correct, the last paren closes the paren starting at "(you can use the ..." above. Parens within parens is perhaps not the best form, however.
EDIT: comment race :)
