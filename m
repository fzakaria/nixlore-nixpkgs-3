From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Mon, 13 May 2019 06:55:22 +0000
Message-ID: <60198.rc283206745@nixpkgs.nixlore.dev>
In-Reply-To: <60198.rc283153287@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev> <60198.rc283153287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#discussion_r283206745
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxmlxx/default.nix b/pkgs/development/libraries/libxmlxx/default.nix
> @@ -16,11 +15,18 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with stdenv.lib; {
> -    homepage = http://libxmlplusplus.sourceforge.net/;
> +    homepage = "http://libxmlplusplus.sourceforge.net/";
>      description = "C++ wrapper for the libxml2 XML parser library";
>      license = licenses.lgpl2Plus;
>      platforms = platforms.unix;
>      maintainers = with maintainers; [ phreedom ];
> +    repositories.git = "https://gitlab.gnome.org/GNOME/libxmlplusplus/";

see https://github.com/NixOS/nixpkgs/issues/61435. if ratified perhaps we can use it widespread.
