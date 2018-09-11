From: "stesie" <stesie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linphone: enable gtk ui
Date: Tue, 11 Sep 2018 15:32:14 +0000
Message-ID: <46523.rc216714274@nixpkgs.nixlore.dev>
In-Reply-To: <46523.rc216696839@nixpkgs.nixlore.dev>
References: <46523@nixpkgs.nixlore.dev> <46523.rc216696839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46523#discussion_r216714274
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/default.nix b/pkgs/applications/networking/instant-messengers/linphone/default.nix
> @@ -18,6 +18,12 @@ stdenv.mkDerivation rec {
>      sha256 = "0az2ywrpx11sqfb4s4r2v726avcjf4k15bvrqj7xvhz7hdndmh0j";
>    };
>  
> +  cmakeFlags = "-DENABLE_GTK_UI=ON";
> +
> +  postPatch = ''
> +    touch coreapi/liblinphone_gitversion.h

The source file `gtk/main.c` depends on this file.  Linphone actually has two build systems, one based on cmake, the other one based on autoconf/automake.  The `coreapi/Makefile.am` file actually provides the `liblinphone_gitversion.h` file (by just touching it), however cmake doesn't.  Since otherwise the build would now fail I just touch the file (like `coreapi/Makefile.am` would)
