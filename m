From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weston: 5.0.0 -> 6.0.0
Date: Fri, 29 Mar 2019 23:55:58 +0000
Message-ID: <58522.rc270602306@nixpkgs.nixlore.dev>
In-Reply-To: <58522.patch.976b37d11086@nixpkgs.nixlore.dev>
References: <58522@nixpkgs.nixlore.dev> <58522.patch.976b37d11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58522#discussion_r270602306
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
> @@ -1,42 +1,47 @@
> [...]
> +    "-Dbackend-wayland=true"
> +    "-Dbackend-headless=true"
> +    "-Dbackend-fbdev=true"
> +    "-Dbackend-rdp=${if freerdp == null then "true" else "false"}"
> +    "-Dscreenshare=true"
> +    "-Dweston-launch=true"
> +    "-Dremoting=false" # TODO
> +    "-Dsimple-dmabuf-drm=auto"

Since we use `-Dauto_features=disabled` I guess this should be the same as `[]` / none (https://github.com/wayland-project/weston/blob/292aaf930832f152efabf0e6314d17dbbe70271d/clients/meson.build#L304) - is that intended?
