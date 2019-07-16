From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-crypt: include man pages in output
Date: Tue, 16 Jul 2019 19:40:41 +0000
Message-ID: <64936.rc304086232@nixpkgs.nixlore.dev>
In-Reply-To: <64936.patch.1e9373cb594c@nixpkgs.nixlore.dev>
References: <64936@nixpkgs.nixlore.dev> <64936.patch.1e9373cb594c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64936#discussion_r304086232
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix b/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix
> @@ -12,16 +14,26 @@ stdenv.mkDerivation rec {
> [...]
> -    wrapProgram $out/bin/* --prefix PATH : $out/bin:${git}/bin:${gnupg}/bin
> +  makeFlags = [
> +    "ENABLE_MAN=yes"
> +    "DOCBOOK_XSL=${docbook_xsl}/share/xml/docbook-xsl-nons/manpages/docbook.xsl"
> +  ];
> +
> +  installFlags = [
> +    "PREFIX=${placeholder ''out''}"

I think it might have been my mistake to make this an `installFlags`? (should be `makeFlags`)
