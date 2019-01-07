From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Adding Russian dictionary for hunspell
Date: Mon, 07 Jan 2019 15:09:32 +0000
Message-ID: <53564.rc245684521@nixpkgs.nixlore.dev>
In-Reply-To: <53564.patch.d4479fae86ac@nixpkgs.nixlore.dev>
References: <53564@nixpkgs.nixlore.dev> <53564.patch.d4479fae86ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53564#discussion_r245684521
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -250,6 +250,41 @@ let
> [...]
> +    { shortName, shortDescription, dictFileName }:
> +    stdenv.mkDerivation rec {
> +      name = "hunspell-dict-${shortName}-BB-${version}";
> +      version = "20131101";
> +      folderName = "ru_RU_UTF-8_${version}";
> +
> +      src = fetchurl {
> +        url = "https://bitbucket.org/Shaman_Alex/russian-dictionary-hunspell/downloads/ru_RU_UTF-8_${version}.zip";

I think if you hardcode a single-language source url, it is fine but then there is no point in defining a function.
