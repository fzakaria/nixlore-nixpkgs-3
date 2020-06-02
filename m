From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wayfire: init at 0.6.0
Date: Tue, 02 Jun 2020 00:09:26 +0000
Message-ID: <86606.rc433552464@nixpkgs.nixlore.dev>
In-Reply-To: <86606.rc422467975@nixpkgs.nixlore.dev>
References: <86606@nixpkgs.nixlore.dev> <86606.rc422467975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86606#discussion_r433552464
X-GitHub-Login: alyssais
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

So that Wayfire default configuration files can be placed in /etc. Otherwise people would have no way to set those, because Wayfire would look in its prefix, which can’t be altered.
