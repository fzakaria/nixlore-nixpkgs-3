From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webkitgtk: cleanups
Date: Thu, 05 Dec 2019 12:51:35 +0000
Message-ID: <75043.rc354294274@nixpkgs.nixlore.dev>
In-Reply-To: <75043.rc354291251@nixpkgs.nixlore.dev>
References: <75043@nixpkgs.nixlore.dev> <75043.rc354291251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75043#discussion_r354294274
X-GitHub-Login: worldofpeace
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

Hmm, I do see `cmake: enabled parallel building` in the output without this.
It seems somehow by word of mouth we convinced each other it was otherwise :rofl:
