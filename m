From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxtyping: init at 1.8.3
Date: Sat, 16 Feb 2019 03:10:35 +0000
Message-ID: <55490.rc257443588@nixpkgs.nixlore.dev>
In-Reply-To: <55490.patch.773bd62dc916@nixpkgs.nixlore.dev>
References: <55490@nixpkgs.nixlore.dev> <55490.patch.773bd62dc916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55490#discussion_r257443588
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/t4kcommon/default.nix b/pkgs/games/t4kcommon/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "tux4kids";
> +    repo = "t4kcommon";
> +    rev = "ade707815de62d8816723ed6de57cc7955414b5d";
> +    sha256 = "13q02xpmps9qg8zrzzy2gzv4a6afgi28lxk4z242j780v0gphchp";
> +  };
> +

Can you add `fetchurl` https://salsa.debian.org/tux4kids-pkg-team/t4kcommon/raw/f7073fa384f5a725139f54844e59b57338b69dc7/debian/patches/libpng16.patch to `patches` with a comment that it comes from https://salsa.debian.org/tux4kids-pkg-team/t4kcommon/tree/debian/debian/patches. That might fix the need for old libpng.
