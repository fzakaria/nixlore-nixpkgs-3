From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3lock-pixeled: init at 1.1.0
Date: Sat, 20 May 2017 17:11:40 +0000
Message-ID: <25761.rc117613511@nixpkgs.nixlore.dev>
In-Reply-To: <25761.rc117613145@nixpkgs.nixlore.dev>
References: <25761@nixpkgs.nixlore.dev> <25761.rc117613145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25761#discussion_r117613511
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/i3lock-pixeled/default.nix b/pkgs/misc/screensavers/i3lock-pixeled/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  patchPhase = ''
> +    substituteInPlace i3lock-pixeled \
> +       --replace i3lock    "${pkgs.i3lock}/bin/i3lock" \
> +       --replace convert   "${pkgs.imagemagick}/bin/convert" \
> +       --replace scrot     "${pkgs.scrot}/bin/scrot" \
> +       --replace playerctl "${pkgs.playerctl}/bin/playerctl#"

fixed in 56835b1eeaa420b40917e8f5303ee834bf8fa098
