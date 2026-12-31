From: "martintrojer" <martintrojer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayward: init at 26.12.2
Date: Thu, 31 Dec 2026 15:36:12 +0000
Message-ID: <608924.rc5110470369@nixpkgs.nixlore.dev>
In-Reply-To: <608924.rc5110310111@nixpkgs.nixlore.dev>
References: <608924@nixpkgs.nixlore.dev> <608924.rc5110310111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608924#discussion_r5110470369
X-GitHub-Login: martintrojer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swayward/package.nix b/pkgs/by-name/sw/swayward/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +    libinput
> +    libxkbcommon
> +    pango
> +    python3
> +    seatd
> +    wayland
> +  ]
> +  ++ lib.optional (withDbus || withScreencastSupport || withSystemd) dbus

Kept `(withDbus || withScreencastSupport || withSystemd)` and added an inline comment: in `Cargo.toml`, both `systemd = ["dbus"]` and `xdp-gnome-screencast = ["dbus", "pipewire"]` imply the `dbus` feature (matching `pkgs/by-name/ni/niri/package.nix`), so overriding `withDbus = false` while leaving either enabled still activates `dbus`.
