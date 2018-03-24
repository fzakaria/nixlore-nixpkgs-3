From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Sat, 24 Mar 2018 05:24:19 +0000
Message-ID: <37012.rc176900836@nixpkgs.nixlore.dev>
In-Reply-To: <37012.rc176899060@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev> <37012.rc176899060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#discussion_r176900836
X-GitHub-Login: matthewbauer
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

We can have it propagate if thia breaks things. The rationale is that things that depend on glib shouldnt need to know about libiconv (esp. setup hooks). Not sure if it breaks glib though?
