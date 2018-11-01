From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add licenses
Date: Thu, 01 Nov 2018 21:20:57 +0000
Message-ID: <49614.rc230203471@nixpkgs.nixlore.dev>
In-Reply-To: <49614.patch.b13ab27360d0@nixpkgs.nixlore.dev>
References: <49614@nixpkgs.nixlore.dev> <49614.patch.b13ab27360d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49614#discussion_r230203471
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jasper/default.nix b/pkgs/development/libraries/jasper/default.nix
> @@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
>      homepage = https://www.ece.uvic.ca/~frodo/jasper/;
>      description = "JPEG2000 Library";
>      platforms = platforms.unix;
> +    license = licenses.bsd3;

https://github.com/mdadams/jasper/blob/master/LICENSE seems closer to BSD-2
But it's actually known by SPDX as [JasPer-2.0](https://spdx.org/licenses/JasPer-2.0.html)

It's not defined in licenses.nix and there is few chances this would be reused by another package so maybe just define it in-line in the package?
