From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] helium-bin: init at 0.23.4.1
Date: Thu, 24 Dec 2026 04:12:35 +0000
Message-ID: <605069.rc5041849327@nixpkgs.nixlore.dev>
In-Reply-To: <605069.patch.520730a80eee@nixpkgs.nixlore.dev>
References: <605069@nixpkgs.nixlore.dev> <605069.patch.520730a80eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605069#discussion_r5041849327
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224041235.mWEcu7lXmUIQL0kAXxCNBQnzLwUtoSC7DwYM7JVX_Ec@z>

> diff --git a/pkgs/by-name/he/helium-bin/package.nix b/pkgs/by-name/he/helium-bin/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    libxcb
> +    libx11
> +    libxext
> +    libxcomposite
> +    libxdamage
> +    libxfixes
> +    libxrandr
> +  ];

A few dependency notes compared to `google-chrome` / `brave`:
- Use `systemdLibs` instead of full `systemd`.
- Add `gtk3`, `gtk4`, `gsettings-desktop-schemas`, and `adwaita-icon-theme` to `buildInputs` so `wrapGAppsHook3` populates `GSETTINGS_SCHEMAS_PATH` and `XDG_ICON_DIRS`.
- `LD_LIBRARY_PATH` (line 106) currently only includes `libglvnd`, so libraries Chromium `dlopen`s at runtime won't be found: notably `libva` (hardware video decode), `pciutils` (ANGLE `dlopen`s `libpci` to identify GPUs, including for VA-API device selection), `pipewire`, `libpulseaudio`, `wayland`, `libgbm`, `libdrm`, `libkrb5`, `udev`, `vulkan-loader`, and `speechd-minimal`.
- Suffix `PATH` with `xdg-utils` (and `coreutils`) as a fallback for `xdg-open`/`xdg-settings`.
