From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] OpenCL things
Date: Sat, 10 Feb 2018 08:29:02 +0000
Message-ID: <34797.rc167392907@nixpkgs.nixlore.dev>
In-Reply-To: <34797.patch.7f7e117c9483@nixpkgs.nixlore.dev>
References: <34797@nixpkgs.nixlore.dev> <34797.patch.7f7e117c9483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34797#discussion_r167392907
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hwloc/default.nix b/pkgs/development/libraries/hwloc/default.nix
> @@ -24,7 +25,7 @@ stdenv.mkDerivation rec {
>    # derivation and set optional dependencies to `null'.
>    buildInputs = stdenv.lib.filter (x: x != null)
>     ([ expat ncurses ]
> -     ++  (optionals x11Support [ cairo libX11 ])
> +     ++  (optionals x11Support [ libX11 cairo ])

accidental?
