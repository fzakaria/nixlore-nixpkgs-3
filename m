From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb-compat: 0.1.5 -> 0.1.7 && change libusb source to GitHub
Date: Sun, 08 Mar 2020 19:36:00 +0000
Message-ID: <48434.rc389398564@nixpkgs.nixlore.dev>
In-Reply-To: <48434.patch.aa63d51a34d0@nixpkgs.nixlore.dev>
References: <48434@nixpkgs.nixlore.dev> <48434.patch.aa63d51a34d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48434#discussion_r389398564
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusb1/default.nix b/pkgs/development/libraries/libusb1/default.nix
> @@ -43,8 +48,4 @@ stdenv.mkDerivation (rec {
>      license = licenses.lgpl21Plus;
>      maintainers = [ ];
>    };
> -} // stdenv.lib.optionalAttrs withStatic {
> -  # Carefully added here to avoid a mass rebuild.
> -  # Inline this the next time this package changes.

I've inlined this statement as we're changing the expression anyways.
