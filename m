From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway-beta: init at 1.0-beta1
Date: Tue, 23 Oct 2018 11:09:02 +0000
Message-ID: <48829.rc227339967@nixpkgs.nixlore.dev>
In-Reply-To: <48829.patch.d9695cb80d9c@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev> <48829.patch.d9695cb80d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829#discussion_r227339967
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -1,40 +1,62 @@
> [...]
> +    ] ++ stdenv.lib.optional mesonBuild [ meson ninja
> +    ];
> +
> +
> +    buildInputs = [
> +      wayland wlc libxkbcommon pcre json_c dbus
> +      pango cairo libinput libcap pam gdk_pixbuf libpthreadstubs
> +      libXdmcp wlroots wayland-protocols git

I didn't look at the source, but having `git` in `buildInputs` looks unusual for this kind of package. Why is this required?
