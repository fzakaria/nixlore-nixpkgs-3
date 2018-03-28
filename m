From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Wed, 28 Mar 2018 13:13:45 +0000
Message-ID: <35482.rc177744157@nixpkgs.nixlore.dev>
In-Reply-To: <35482.rc172063312@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev> <35482.rc172063312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#discussion_r177744157
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rrootage/default.nix b/pkgs/games/rrootage/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +in stdenv.mkDerivation {
> +  name = "rrootage-${version}";
> +  src = fetchurl {
> +    url = "http://downloads.sourceforge.net/rrootage/rRootage-${version}.tar.gz";
> +    sha256 = "01zzg4ih3kmbhsn1p9zr7g8srv1d2dhrp8cdd86y9qq233idnkln";
> +  };
> +
> +  patches = [

Or the "high res by default" patch or the "windowed mode" patch, which are both _really_ useful but not strictly necessary
