From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3lock-pixeled: init at 1.1.0
Date: Sat, 20 May 2017 16:50:59 +0000
Message-ID: <25761.rc117613145@nixpkgs.nixlore.dev>
In-Reply-To: <25761.patch.1deb1a30c881@nixpkgs.nixlore.dev>
References: <25761@nixpkgs.nixlore.dev> <25761.patch.1deb1a30c881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25761#discussion_r117613145
X-GitHub-Login: Ma27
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

I think that this breaks the executable as `#` is interpreted as comment in a shell file, right?
