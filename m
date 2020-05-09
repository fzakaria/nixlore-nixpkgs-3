From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wayfire: init at 0.6.0
Date: Sat, 09 May 2020 08:17:33 +0000
Message-ID: <86606.rc422468299@nixpkgs.nixlore.dev>
In-Reply-To: <86606.patch.febdd0582e98@nixpkgs.nixlore.dev>
References: <86606@nixpkgs.nixlore.dev> <86606.patch.febdd0582e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86606#discussion_r422468299
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wf-config.nix b/pkgs/applications/window-managers/wayfire/wf-config.nix
> @@ -0,0 +1,40 @@
> [...]
> +      sha256 = "152744xgi9ha135r7qfyivdl5cgcp9kik224ncwqv9a480m7nwj6";
> +    })
> +  ];
> +
> +  strictDeps = true;
> +  nativeBuildInputs = [ meson ninja pkg-config ];
> +  buildInputs = [ libevdev libxml2 ];
> +  propagatedBuildInputs = [ glm ];

Out of curiosity, why is `propagatedBuildInputs` used here for the `glm` dep?
