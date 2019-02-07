From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell-dicts: add support for Hungarian dictionary
Date: Thu, 07 Feb 2019 20:18:45 +0000
Message-ID: <55412.rc254852415@nixpkgs.nixlore.dev>
In-Reply-To: <55412.patch.27e308936090@nixpkgs.nixlore.dev>
References: <55412@nixpkgs.nixlore.dev> <55412.patch.27e308936090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55412#discussion_r254852415
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -250,6 +250,35 @@ let
> [...]
> +    , shortDescription
> +    , dictFileName
> +    , license
> +    , readmeFile ? "README_${dictFileName}.txt"
> +    , sourceRoot ? dictFileName }:
> +    mkDict rec {
> +      name = "hunspell-dict-${shortName}-libreoffice-${version}";
> +      version = "6.2.0.3";

I am a bit tentative on using LibreOffice's version here. It is certainly simpler to keep track source updates this way but it doesn't communicate the upstream version number of the dictionary (1.7 for Hungarian in this case)
