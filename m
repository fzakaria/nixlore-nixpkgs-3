From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] herbstluftwm: 0.7.2 -> 0.8.1
Date: Fri, 01 May 2020 21:42:52 +0000
Message-ID: <84853.rc418750649@nixpkgs.nixlore.dev>
In-Reply-To: <84853.patch.2af9e07c0850@nixpkgs.nixlore.dev>
References: <84853@nixpkgs.nixlore.dev> <84853.patch.2af9e07c0850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84853#discussion_r418750649
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/herbstluftwm/default.nix b/pkgs/applications/window-managers/herbstluftwm/default.nix
> @@ -1,27 +1,47 @@
> [...]
> +    cmake
> +    pkgconfig
> +  ] ++ stdenv.lib.optional withDoc asciidoc;
>  
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ glib libX11 libXext libXinerama ];
> +  buildInputs = [
> +    glib

glib is no longer needed since the code has been rewritten to C++
