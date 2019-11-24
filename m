From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Refresh LinPhone ecosystem
Date: Sun, 24 Nov 2019 16:21:07 +0000
Message-ID: <74043.rc349932960@nixpkgs.nixlore.dev>
In-Reply-To: <74043.patch.9c4f51220eeb@nixpkgs.nixlore.dev>
References: <74043@nixpkgs.nixlore.dev> <74043.patch.9c4f51220eeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74043#discussion_r349932960
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/default.nix b/pkgs/applications/networking/instant-messengers/linphone/default.nix
> @@ -27,21 +26,23 @@ stdenv.mkDerivation rec {
> [...]
> -    -I${cairo.dev}/include/cairo -I${pango.dev}/include/pango-1.0
> -    -I${gtk2}/lib/gtk-2.0/include
> -    -DLIBLINPHONE_GIT_VERSION=\"v${version}\"
> -    ";
> +  NIX_CFLAGS_COMPILE = [
> +    "-Wno-error"
> +    "-I${glib.dev}/include/glib-2.0"
> +    "-I${glib.out}/lib/glib-2.0/include -I${gtk2.dev}/include/gtk-2.0/"

Maybe if it is split into strings, there should be a string per logical part?
