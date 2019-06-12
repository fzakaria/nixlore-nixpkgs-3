From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: split python module out
Date: Wed, 12 Jun 2019 00:36:56 +0000
Message-ID: <58859.rc292709720@nixpkgs.nixlore.dev>
In-Reply-To: <58859.rc292700025@nixpkgs.nixlore.dev>
References: <58859@nixpkgs.nixlore.dev> <58859.rc292700025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58859#discussion_r292709720
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vapoursynth/default.nix b/pkgs/development/libraries/vapoursynth/default.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
>      sha256 = "09fj4k75cksx1imivqfyr945swlr8k392kkdgzldwc4404qv82s6";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig autoreconfHook nasm ];
> +  nativeBuildInputs = [ pkgconfig autoreconfHook nasm python3 makeWrapper ];

This python3 seems to be needed to get the toPythonPath in the wrapProgram call below to work.

> Does vapoursynth's Python module have dependencies on any non-standard modules?

No, the current ones are only used during the build.
