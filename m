From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wayfire: init at 0.6.0
Date: Tue, 02 Jun 2020 01:08:42 +0000
Message-ID: <86606.rc433567492@nixpkgs.nixlore.dev>
In-Reply-To: <86606.rc422467834@nixpkgs.nixlore.dev>
References: <86606@nixpkgs.nixlore.dev> <86606.rc422467834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86606#discussion_r433567492
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +      (fetchpatch {
> +        url = "https://github.com/WayfireWM/wayfire/commit/39096c8b544d06addf88234a16a93f9a2aada07c.patch";
> +        sha256 = "0in6mcx045grbdxwzgckhyfvffq7xs5k1n3pij6fxh9ckjylpx5k";
> +      })
> +    ];
> +
> +    strictDeps = true;
> +    nativeBuildInputs = [ meson ninja pkg-config wayland git ];

Wayland was there for wayland-scanner. Not sure why git was there. Seems to work fine without it so I’ll drop it.
