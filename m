From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-twitch: init a unstable-2019-05-20
Date: Tue, 29 Oct 2019 14:58:21 +0000
Message-ID: <72217.rc340129397@nixpkgs.nixlore.dev>
In-Reply-To: <72217.patch.58844a268ec3@nixpkgs.nixlore.dev>
References: <72217@nixpkgs.nixlore.dev> <72217.patch.58844a268ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72217#discussion_r340129397
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-twitch/default.nix b/pkgs/applications/video/gnome-twitch/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "-Dbuild-player-backends=gstreamer-cairo,gstreamer-opengl,gstreamer-clutter,mpv-opengl"
> +  ];
> +  postPatch = ''
> +    chmod +x meson_post_install.py
> +    patchShebangs meson_post_install.py
> +    substituteInPlace meson_post_install.py \
> +      --replace "update-desktop-database" \
> +                "${desktop-file-utils}/bin/update-desktop-database" \

Couldn't we just add `desktop-file-utils` to `nativeBuildInputs`?
