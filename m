From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] librepcb-unstable: init at 2017-12-29
Date: Mon, 08 Jan 2018 23:52:06 +0000
Message-ID: <33630.rc160287007@nixpkgs.nixlore.dev>
In-Reply-To: <33630.patch.900e9713c42a@nixpkgs.nixlore.dev>
References: <33630@nixpkgs.nixlore.dev> <33630.patch.900e9713c42a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33630#discussion_r160287007
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/librepcb/default.nix b/pkgs/applications/science/electronics/librepcb/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +		url = "git://github.com/LibrePCB/LibrePCB";
> +		rev = "4efb06fa42755abc5e606da4669cc17e8de2f8c6";
> +		sha256 = "0r33fm1djqpy0dzvnf5gv2dfh5nj2acaxb7w4cn8yxdgrazjf7ak";
> +	};
> +
> +	enableParallelBuilding=true;
> +
> +	nativeBuildInputs = [ qmake qttools qtbase ];

Is `qtbase` really a nativeBuildInput? Wouldn't that be a regular `buildInput` since it is most likely only used for linking/headers?
