From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volume_key: cross compilation fixes
Date: Thu, 21 Mar 2019 15:46:57 +0000
Message-ID: <58054.rc267824025@nixpkgs.nixlore.dev>
In-Reply-To: <58054.rc267808518@nixpkgs.nixlore.dev>
References: <58054@nixpkgs.nixlore.dev> <58054.rc267808518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58054#discussion_r267824025
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/volume-key/default.nix b/pkgs/development/libraries/volume-key/default.nix
> @@ -15,9 +18,18 @@ in stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "man" "dev" "py" ];
>  
> -  nativeBuildInputs = [ autoreconfHook pkgconfig gettext python3 ncurses swig ];
> +  nativeBuildInputs = [ autoconf automake libtool pkgconfig gettext swig ];
>  
> -  buildInputs = [ glib cryptsetup nss utillinux gpgme ];
> +  buildInputs = [ autoreconfHook glib cryptsetup nss utillinux gpgme ncurses ];

placing it in `nativeBuildInputs` causes `autoreconf` to fail to find `gpgme`:
```
configure.ac:47: warning: macro 'AM_PATH_GPGME' not found in library
autoreconf: running: /nix/store/givz468l2rnq7qp42d5r471mj51sdqsd-autoconf-2.69/bin/autoconf --force
configure.ac:47: error: possibly undefined macro: AM_PATH_GPGME
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
```
