From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webkitgtk: cleanups
Date: Thu, 05 Dec 2019 12:44:58 +0000
Message-ID: <75043.rc354291251@nixpkgs.nixlore.dev>
In-Reply-To: <75043.patch.c2ba06d09f8f@nixpkgs.nixlore.dev>
References: <75043@nixpkgs.nixlore.dev> <75043.patch.c2ba06d09f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75043#discussion_r354291251
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -40,54 +77,99 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DENABLE_WEB_AUDIO=OFF"
> +    "-DENABLE_X11_TARGET=OFF"
> +    "-DUSE_ACCELERATE=0"
> +    "-DUSE_SYSTEM_MALLOC=ON"
> +  ] ++ optional (!enableGtk2Plugins) "-DENABLE_PLUGIN_PROCESS_GTK2=OFF"
> +    ++ optional stdenv.isLinux "-DENABLE_GLES2=ON";
> +
> +  enableParallelBuilding = true;

I think this shouldn't be needed as the `cmake` setup hook enables parallel building by default. Wonder if the issue could be somewhere else if the package requires having it set explicitly.
