From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Sat, 24 Mar 2018 03:55:45 +0000
Message-ID: <37012.rc176899060@nixpkgs.nixlore.dev>
In-Reply-To: <37012.patch.ed2a9cf65fe2@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev> <37012.patch.ed2a9cf65fe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#discussion_r176899060
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -66,10 +66,9 @@ stdenv.mkDerivation rec {
> [...]
>      ++ optionals doCheck [ tzdata libxml2 desktop-file-utils shared-mime-info ];
>  
> -  nativeBuildInputs = [ pkgconfig gettext perl python ];
> +  nativeBuildInputs = [ pkgconfig gettext perl python libintl libiconv ];
>  
> -  propagatedBuildInputs = [ zlib libffi libiconv ]
> -    ++ libintlOrEmpty;
> +  propagatedBuildInputs = [ zlib libffi ];

I'm not sure if it's right or wrong, but noticed this (while investigating problems w/musl and missing libiconv)--
what's the rationale for removing libiconv from propagated build inputs here?
