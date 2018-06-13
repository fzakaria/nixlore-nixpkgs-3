From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ispell: fix compilation on Darwin
Date: Wed, 13 Jun 2018 23:15:28 +0000
Message-ID: <41951.rc195263894@nixpkgs.nixlore.dev>
In-Reply-To: <41951.rc195262090@nixpkgs.nixlore.dev>
References: <41951@nixpkgs.nixlore.dev> <41951.rc195262090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41951#discussion_r195263894
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ispell/default.nix b/pkgs/tools/text/ispell/default.nix
> @@ -22,8 +22,8 @@ stdenv.mkDerivation rec {
>      ./patches/0030-Display-whole-multibyte-character.patch
>    ];
>    postPatch = ''
> +    if [ ! stdenv.isDarwin ]; then echo "#define USG" >> local.h; fi

Thanks for the suggestion.
