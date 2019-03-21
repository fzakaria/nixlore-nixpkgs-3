From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volume_key: cross compilation fixes
Date: Thu, 21 Mar 2019 15:16:59 +0000
Message-ID: <58054.rc267808518@nixpkgs.nixlore.dev>
In-Reply-To: <58054.patch.30dd92fb000c@nixpkgs.nixlore.dev>
References: <58054@nixpkgs.nixlore.dev> <58054.patch.30dd92fb000c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58054#discussion_r267808518
X-GitHub-Login: matthewbauer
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

Autoreconfhook should definitely be in nativeBuildInputs.
