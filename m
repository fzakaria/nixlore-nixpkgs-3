From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] classicube: init at 1.0.7
Date: Sun, 29 Nov 2020 04:40:38 +0000
Message-ID: <67569.rc532154564@nixpkgs.nixlore.dev>
In-Reply-To: <67569.patch.6530842e5612@nixpkgs.nixlore.dev>
References: <67569@nixpkgs.nixlore.dev> <67569.patch.6530842e5612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67569#discussion_r532154564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/classicube/default.nix b/pkgs/games/classicube/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  patches = [ ./font-patch.patch ];
> +
> +  font = "${liberation-sans-narrow}/share/fonts/truetype/LiberationSansNarrow-Regular.ttf";
> +
> +  postPatch = ''
> +    substituteInPlace Platform.c --replace %fontdir% ${font}
> +    substituteInPlace Makefile --replace JOBS=1 JOBS=${ if enableParallelBuilding then "$NIX_BUILD_CORES" else "1"}
> +  '';

Can you make this conditional on enableParallelBuilding and replace JOBS with NIX_BUILD_CORES? Also NIX_BUILD_CORES should always be 1 or more I think.
