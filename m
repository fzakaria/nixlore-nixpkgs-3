From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helio-workstation: init at 2.2
Date: Mon, 22 Jul 2019 12:38:15 +0000
Message-ID: <65238.rc305821910@nixpkgs.nixlore.dev>
In-Reply-To: <65238.rc305633689@nixpkgs.nixlore.dev>
References: <65238@nixpkgs.nixlore.dev> <65238.rc305633689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65238#discussion_r305821910
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/helio-workstation/default.nix b/pkgs/applications/audio/helio-workstation/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    alsaLib freetype xorg.libX11 xorg.libXext xorg.libXinerama xorg.libXrandr
> +    xorg.libXcursor xorg.libXcomposite curl libGL libjack2 gnome3.zenity
> +  ];
> +
> +  nativeBuildInputs = [ pkgconfig makeWrapper ];
> +
> +  preBuild = "cd Projects/LinuxMakefile";
> +  buildFlags = [ "CONFIG=Release64" ];

The error we got is indicative of an unawareness of aarch64-linux.
I would set `platforms` to `[  "x86_64-linux"  ]`
