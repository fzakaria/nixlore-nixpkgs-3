From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: fix plugins
Date: Tue, 28 Aug 2018 07:43:06 +0000
Message-ID: <45687.rc213212701@nixpkgs.nixlore.dev>
In-Reply-To: <45687.rc213182201@nixpkgs.nixlore.dev>
References: <45687@nixpkgs.nixlore.dev> <45687.rc213182201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45687#discussion_r213212701
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/navit/default.nix b/pkgs/applications/misc/navit/default.nix
> @@ -68,10 +68,10 @@ stdenv.mkDerivation rec {
>    '';
>  
>    # TODO: fix upstream?
> +  libPath = stdenv.lib.makeLibraryPath ([ stdenv.cc.libc ] ++ buildInputs );

which means, that nix variables do not become environment variables in the build.
