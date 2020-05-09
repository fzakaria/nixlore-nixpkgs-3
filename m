From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wayfire: init at 0.6.0
Date: Sat, 09 May 2020 08:18:19 +0000
Message-ID: <86606.rc422468374@nixpkgs.nixlore.dev>
In-Reply-To: <86606.patch.8e0f7cccd2da@nixpkgs.nixlore.dev>
References: <86606@nixpkgs.nixlore.dev> <86606.patch.8e0f7cccd2da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86606#discussion_r422468374
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wf-shell.nix b/pkgs/applications/window-managers/wayfire/wf-shell.nix
> @@ -0,0 +1,61 @@
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/WayfireWM/wf-shell/commit/2c97d63cde3fd683f3b4159f459a5116e1a539f3.patch";
> +      sha256 = "0pfi6x1ddm9bbhmy48bxmgvqpl754d3f7q91703mzfza0rlwpr4q";
> +    })
> +  ];
> +
> +  strictDeps = true;
> +  nativeBuildInputs = [ meson ninja pkg-config wayland git ];

~Again, isn't this missing the `wrapGAppsHook`~?
It is not, because of `gnome.gtk` in `buildInputs`?
