From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: split python module out
Date: Tue, 11 Jun 2019 23:38:31 +0000
Message-ID: <58859.rc292700025@nixpkgs.nixlore.dev>
In-Reply-To: <58859.patch.37b584491896@nixpkgs.nixlore.dev>
References: <58859@nixpkgs.nixlore.dev> <58859.patch.37b584491896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58859#discussion_r292700025
X-GitHub-Login: Shados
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

You now have two separate `python3` executables in `$PATH` in the builder. Given the libraries included in the one a couple lines down, I'm assuming that one is actually used during the build process, not this one?

Does vapoursynth's Python module have dependencies on any non-standard modules?
