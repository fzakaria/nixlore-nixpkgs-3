From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] librepcb-unstable: init at 2017-12-29
Date: Mon, 08 Jan 2018 23:48:10 +0000
Message-ID: <33630.rc160286444@nixpkgs.nixlore.dev>
In-Reply-To: <33630.patch.900e9713c42a@nixpkgs.nixlore.dev>
References: <33630@nixpkgs.nixlore.dev> <33630.patch.900e9713c42a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33630#discussion_r160286444
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/librepcb/default.nix b/pkgs/applications/science/electronics/librepcb/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +	enableParallelBuilding=true;
> +
> +	nativeBuildInputs = [ qmake qttools qtbase ];
> +
> +	patches = [ ./fix-2017-12.patch ];
> +
> +	#recursive qmake building is required -> therefore this line is required (qmake -r)
> +	preBuild = "mkdir build && cd build && qmake -r ../librepcb.pro PREFIX=$out QMAKE_LRELEASE=${stdenv.lib.getDev qttools.dev}/bin/lrelease";

You can probably just do `qmakeFlags = [ "-r" ];` instead of your `preBuild` line. There are qmke hooks in-place that take care of the `PREFIX` and `QMAKE_LRELEASE` etc...
