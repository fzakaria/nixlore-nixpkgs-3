From: "o1lo01ol1o" <o1lo01ol1o@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Updated proj to 6.1.0
Date: Sat, 15 Jun 2019 17:09:45 +0000
Message-ID: <63134.c502383449@nixpkgs.nixlore.dev>
In-Reply-To: <63134@nixpkgs.nixlore.dev>
References: <63134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63134#issuecomment-502383449
X-GitHub-Login: o1lo01ol1o
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you prefer that or linking libspatialite to the previous version? I believe the latter keeps the bounds closer to the documented bounds for libspatialite.

Sent from my iPhone

> On Jun 15, 2019, at 12:30 PM, Vincent Laporte <notifications@github.com> wrote:
>
> This breaks libspatialite; here is a possible patch:
>
> diff --git a/pkgs/development/libraries/libspatialite/default.nix b/pkgs/development/libraries/libspatialite/default.nix
> index 8e7b539527e..df8134ef9e0 100644
> --- a/pkgs/development/libraries/libspatialite/default.nix
> +++ b/pkgs/development/libraries/libspatialite/default.nix
> @@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
>
>    enableParallelBuilding = true;
>
> +  CFLAGS = "-DACCEPT_USE_OF_DEPRECATED_PROJ_API_H=1";
> +
>    postInstall = "" + optionalString stdenv.isDarwin ''
>      ln -s $out/lib/mod_spatialite.{so,dylib}
>    '';
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or mute the thread.
