From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.volume-mixer: bring it back and fix it
Date: Tue, 01 Dec 2020 08:27:07 +0000
Message-ID: <87481.rc533151036@nixpkgs.nixlore.dev>
In-Reply-To: <87481.patch.7a090b839984@nixpkgs.nixlore.dev>
References: <87481@nixpkgs.nixlore.dev> <87481.patch.7a090b839984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87481#discussion_r533151036
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/volume-mixer/default.nix b/pkgs/desktops/gnome-3/extensions/volume-mixer/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace ./shell-volume-mixer@derhofbauer.at/pautils/pa.py \
> +        --subst-var-by pulseaudio ${pulseaudio}
> +  '';
> +
> +  # Could use the Makefile, but it requires npm...

Ideally, we would ask upstream to make the dependency installation optional and allow using sassc from `PATH`.
