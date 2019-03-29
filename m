From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weston: 5.0.0 -> 6.0.0
Date: Fri, 29 Mar 2019 23:57:51 +0000
Message-ID: <58522.rc270602532@nixpkgs.nixlore.dev>
In-Reply-To: <58522.patch.976b37d11086@nixpkgs.nixlore.dev>
References: <58522@nixpkgs.nixlore.dev> <58522.patch.976b37d11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58522#discussion_r270602532
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
> @@ -1,42 +1,47 @@
> [...]
> +    "-Dscreenshare=true"
> +    "-Dweston-launch=true"
> +    "-Dremoting=false" # TODO
> +    "-Dsimple-dmabuf-drm=auto"
> +    "-Dtest-junit-xml=false"
> +    #"--enable-clients"
> +    #"--disable-setuid-install" # prevent install target to chown root weston-launch, which fails
> +  ] ++ stdenv.lib.optional (vaapi != null) "-Dbackend-drm-screencast-vaapi=true"

The default should be `true` (https://github.com/wayland-project/weston/blob/master/meson_options.txt#L12) - shouldn't we set if to `false` if `vaapi == null` then?
