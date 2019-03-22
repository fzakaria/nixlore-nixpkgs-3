From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawpile: add build options and split into multiple top-level attrs
Date: Fri, 22 Mar 2019 20:11:16 +0000
Message-ID: <57573.rc268323345@nixpkgs.nixlore.dev>
In-Reply-To: <57573.patch.26e8b98b1bc3@nixpkgs.nixlore.dev>
References: <57573@nixpkgs.nixlore.dev> <57573.patch.26e8b98b1bc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57573#discussion_r268323345
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawpile/default.nix b/pkgs/applications/graphics/drawpile/default.nix
> @@ -25,24 +34,47 @@ stdenv.mkDerivation rec {
> [...]
>      cmake
> -    qtbase qtsvg qtmultimedia qttools
>      karchive
> -    # optional deps:
> -    #   server-specific:
> -    libsodium # ext-auth support
> +  ];
> +  clientDeps = [

You unconditionally pass `clientDeps`, `serverDeps`, `kisDeps`, `serverOptionalDeps` and `clientOptionalDeps` as attributes to derivation which effectively makes all of the possible dependencies required to be built before building this derivation.
