From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add new package "ncpamixer"
Date: Sun, 04 Feb 2018 08:08:28 +0000
Message-ID: <34564.rc165836621@nixpkgs.nixlore.dev>
In-Reply-To: <34564.patch.22df03f39e0b@nixpkgs.nixlore.dev>
References: <34564@nixpkgs.nixlore.dev> <34564.patch.22df03f39e0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34564#discussion_r165836621
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ncpamixer/default.nix b/pkgs/applications/audio/ncpamixer/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  buildInputs = [ ncurses libpulseaudio ];
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +
> +  configurePhase = ''
> +    make PREFIX=$out
> +  '';
> +
> +  meta = with stdenv.lib; {

Will you be the maintainer of this expression?
