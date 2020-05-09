From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wayfire: init at 0.6.0
Date: Sat, 09 May 2020 08:13:40 +0000
Message-ID: <86606.rc422467975@nixpkgs.nixlore.dev>
In-Reply-To: <86606.patch.89e8489d86dd@nixpkgs.nixlore.dev>
References: <86606@nixpkgs.nixlore.dev> <86606.patch.89e8489d86dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86606#discussion_r422467975
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    strictDeps = true;
> +    nativeBuildInputs = [ meson ninja pkg-config wayland git ];
> +    buildInputs = [
> +      cairo libdrm libexecinfo libinput libjpeg libxkbcommon wayland
> +      wayland-protocols wf-config wlroots
> +    ];
> +
> +    mesonFlags = [ "--sysconfdir" "/etc" ];

Why is this needed?
