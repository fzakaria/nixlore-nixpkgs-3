From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: fix cross
Date: Thu, 28 Mar 2019 21:37:50 +0000
Message-ID: <58505.rc270209211@nixpkgs.nixlore.dev>
In-Reply-To: <58505.patch.b34254f7292a@nixpkgs.nixlore.dev>
References: <58505@nixpkgs.nixlore.dev> <58505.patch.b34254f7292a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58505#discussion_r270209211
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
> @@ -83,6 +83,7 @@ in stdenv.mkDerivation rec {
>      # `-I' flags to be propagated.
>      sed -i "src/cairo.pc.in" \
>          -es'|^Cflags:\(.*\)$|Cflags: \1 -I${freetype.dev}/include/freetype2 -I${freetype.dev}/include|g'
> +    substituteInPlace configure --replace strings $STRINGS

/cc @ericson2314 perhaps we should provide an unprefixed strings?
