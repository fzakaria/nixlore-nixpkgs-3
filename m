From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: fixes
Date: Thu, 08 Mar 2018 23:37:35 +0000
Message-ID: <36581.rc173326642@nixpkgs.nixlore.dev>
In-Reply-To: <36581.rc173325723@nixpkgs.nixlore.dev>
References: <36581@nixpkgs.nixlore.dev> <36581.rc173325723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36581#discussion_r173326642
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/apvlv/default.nix b/pkgs/applications/misc/apvlv/default.nix
> @@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
>      '';
>  
>      license = licenses.lgpl2;
> -    platforms = platforms.unix;
> +    platforms = platforms.linux;

Nope, it breaks on "gdk/gdkx.h" file not found. Looks like it's since been fixed but no release has come out: https://github.com/naihe2010/apvlv/commit/68482526dd9c977c4f9777fd27c99a8d73609cc0
