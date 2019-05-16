From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weston: 5.0.0 -> 6.0.0
Date: Thu, 16 May 2019 20:48:31 +0000
Message-ID: <58522.rc284891775@nixpkgs.nixlore.dev>
In-Reply-To: <58522.patch.976b37d11086@nixpkgs.nixlore.dev>
References: <58522@nixpkgs.nixlore.dev> <58522.patch.976b37d11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58522#discussion_r284891775
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
> @@ -1,44 +1,43 @@
> [...]
> -        "--with-xserver-path=${xwayland.out}/bin/Xwayland"
> -      ];
> +  mesonFlags= [
> +    "-Dbackend-rdp=${boolToString (freerdp != null)}"
> +    "-Dremoting=false" # TODO
> +    "-Dsimple-dmabuf-drm=" # Disables all drivers
> +    "-Dtest-junit-xml=false"
> +    #"--enable-clients"

This was introduced here https://gitlab.freedesktop.org/wayland/weston/commit/60c15080ab24ae2f4347fb04e39f147c51656688 and the clients are defined here: https://gitlab.freedesktop.org/wayland/weston/blob/6.0.0/Makefile.am#L565
