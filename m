From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speechd: 0.8.5 -> 0.8.8, refactored
Date: Thu, 21 Dec 2017 07:58:46 +0000
Message-ID: <32924.rc158214990@nixpkgs.nixlore.dev>
In-Reply-To: <32924.patch.857a71cbc510@nixpkgs.nixlore.dev>
References: <32924@nixpkgs.nixlore.dev> <32924.patch.857a71cbc510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32924#discussion_r158214990
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/speechd/default.nix b/pkgs/development/libraries/speechd/default.nix
> @@ -1,38 +1,59 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig autoreconfHook intltool itstool texinfo ];
> +
> +  propagatedBuildInputs = [ pyxdg ];
> +
> +  buildInputs = [ libtool glib dotconf libsndfile libao libpulseaudio alsaLib ]
> +    ++ optionals withEspeak-ng [ espeak-ng sonic pcaudiolib ]
> +    ++ optional withPico svox
> +    # TODO: add flint/festival support with festival-freebsoft-utils package

`flite` is separate from festival and it is already packaged.
