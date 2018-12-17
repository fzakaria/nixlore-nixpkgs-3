From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsview: init at 0.99
Date: Mon, 17 Dec 2018 16:41:16 +0000
Message-ID: <51796.rc242223367@nixpkgs.nixlore.dev>
In-Reply-To: <51796.rc240824322@nixpkgs.nixlore.dev>
References: <51796@nixpkgs.nixlore.dev> <51796.rc240824322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51796#discussion_r242223367
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/dsview/default.nix b/pkgs/applications/science/electronics/dsview/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    rev = version;
> +    sha256 = "189i3baqgn8k3aypalayss0g489xi0an9hmvyggvxmgg1cvcwka2";
> +};
> +
> +# DSView has special versions of libsigrok and libsigrokdecode that we use here.
> +# They are vendored into the DSView source tree but need to be built differently with different build systems.
> +
> +libsigrokdecode4dsl = stdenv.mkDerivation rec {

You can reuse `src` from dsview if you want:
```nix
{ stdenv, autoreconfHook, check, dsview, glib, pkgconfig, python3 }:

stdenv.mkDerivation rec {
  name = "libsigrokdecode4dsl-${version}";

  inherit (dsview) version src;

  #...
}
```
I would not reuse `meta` though. It's more human-friendly if it's just present in the same file, in my opinion.
