From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: add supports, xkdb, and many fixes
Date: Sun, 26 Aug 2018 19:36:42 +0000
Message-ID: <45657.rc212836787@nixpkgs.nixlore.dev>
In-Reply-To: <45657.rc212835488@nixpkgs.nixlore.dev>
References: <45657@nixpkgs.nixlore.dev> <45657.rc212835488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45657#discussion_r212836787
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/navit/default.nix b/pkgs/applications/misc/navit/default.nix
> @@ -21,34 +31,54 @@ stdenv.mkDerivation rec {
> [...]
>    # TODO: fix upstream?
>    postFixup = ''
>      for lib in $(find "$out/lib/navit/" -iname "*.so" ); do
> -      patchelf --set-rpath ${stdenv.lib.makeLibraryPath buildInputs} $lib
> +      patchelf --set-rpath ${makeLibraryPath buildInputs} $lib
>      done
> +    wrapProgram $out/bin/navit \
> +      --prefix PATH : ${makeBinPath ([ espeak xkbd ] ++ optional speechdSupport [ speechd ]) }

Well if it is an optional dependency according to upstream, I think it is better practice to make it optional. If you think it is essential, you can then default the optional dependency to `true`.
