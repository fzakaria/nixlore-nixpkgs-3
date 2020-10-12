From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: add option to override footprint, symbol and 3d model locations
Date: Mon, 12 Oct 2020 20:18:42 +0000
Message-ID: <85456.rc503512940@nixpkgs.nixlore.dev>
In-Reply-To: <85456.patch.9320c69ecb65@nixpkgs.nixlore.dev>
References: <85456@nixpkgs.nixlore.dev> <85456.patch.9320c69ecb65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85456#discussion_r503512940
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -197,13 +200,16 @@ stdenv.mkDerivation rec {
>      "--prefix XDG_DATA_DIRS : ${cups}/share"
>      "--prefix GIO_EXTRA_MODULES : ${gnome3.dconf}/lib/gio/modules"
>  
> -    "--set KISYSMOD ${footprints}/share/kicad/modules"

You could get away with a rebuild if you'd use the same order of `makeWrapperArgs` for the default build configuration.

Also, it would be better to set the value up above under `let`, and use it here.
