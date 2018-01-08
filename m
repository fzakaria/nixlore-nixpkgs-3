From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] librepcb-unstable: init at 2017-12-29
Date: Mon, 08 Jan 2018 23:30:27 +0000
Message-ID: <33630.rc160283844@nixpkgs.nixlore.dev>
In-Reply-To: <33630.patch.900e9713c42a@nixpkgs.nixlore.dev>
References: <33630@nixpkgs.nixlore.dev> <33630.patch.900e9713c42a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33630#discussion_r160283844
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/librepcb/default.nix b/pkgs/applications/science/electronics/librepcb/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +	#recursive qmake building is required -> therefore this line is required (qmake -r)
> +	preBuild = "mkdir build && cd build && qmake -r ../librepcb.pro PREFIX=$out QMAKE_LRELEASE=${stdenv.lib.getDev qttools.dev}/bin/lrelease";
> +
> +	meta = with stdenv.lib; {
> +		description = "A free EDA software to develop printed circuit boards";
> +		homepage = http://librepcb.org/;
> +		maintainers = with maintainers; [ luz ];

You'll have to add yourself to `lib/maintainers.nix` for that to work.
