From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpmyroom: init at 11.1.0.0508
Date: Sun, 01 Sep 2019 03:41:47 +0000
Message-ID: <63125.rc319742699@nixpkgs.nixlore.dev>
In-Reply-To: <63125.patch.86ddab8e70a9@nixpkgs.nixlore.dev>
References: <63125@nixpkgs.nixlore.dev> <63125.patch.86ddab8e70a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63125#discussion_r319742699
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/hpmyroom/default.nix b/pkgs/applications/networking/hpmyroom/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  buildInputs = let deps = [
> +    libuuid libXtst libXScrnSaver libXfixes alsaLib freetype fontconfig libXext
> +    libGL libpng libxcb libpulseaudio libdrm
> +    glib  # For libgobject
> +    stdenv.cc.cc  # For libstdc++
> +  ] ++ (with gst_all_1; [ gstreamer gst-plugins-base ])
> +    ++ (with xorg; [ libX11 ]);
> +  in map (dep: dep.lib or dep.out or dep) deps;

Why is this needed? Seemed to work fine without it.
