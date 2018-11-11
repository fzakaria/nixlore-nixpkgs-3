From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dRonin: init at 2018-06-30. breakpad: init at 2018-07-06
Date: Sun, 11 Nov 2018 22:37:04 +0000
Message-ID: <43572.rc232507769@nixpkgs.nixlore.dev>
In-Reply-To: <43572.patch.7403ec028610@nixpkgs.nixlore.dev>
References: <43572@nixpkgs.nixlore.dev> <43572.patch.7403ec028610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43572#discussion_r232507769
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/dronin/default.nix b/pkgs/applications/science/robotics/dronin/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +         qtserialport
> +         qtsvg
> +       ];
> +
> +in
> +
> +stdenv_multi.mkDerivation rec {
> +  name = "dRonin-${version}";

[Don’t use uppercase letters in the name attribute — e.g., "mplayer-1.0rc2" instead of "MPlayer-1.0rc2".](https://nixos.org/nixpkgs/manual/#sec-package-naming)
