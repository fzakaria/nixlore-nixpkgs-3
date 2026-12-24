From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] helium-bin: init at 0.23.4.1
Date: Thu, 24 Dec 2026 04:12:35 +0000
Message-ID: <605069.rc5041849349@nixpkgs.nixlore.dev>
In-Reply-To: <605069.patch.520730a80eee@nixpkgs.nixlore.dev>
References: <605069@nixpkgs.nixlore.dev> <605069.patch.520730a80eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605069#discussion_r5041849349
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224041235.d_wYyJJt68HfWiyIrmEsZ4S5y-w8--q2T8pfrxIt-l8@z>

> diff --git a/pkgs/by-name/he/helium-bin/package.nix b/pkgs/by-name/he/helium-bin/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +  '';
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libglvnd ]}"
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
> +    )
> +  '';

- Since `libqt6_shim.so` links against `qt6.qtbase`, prefix `QT_PLUGIN_PATH` with `${qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}` so a desktop session with a different Qt version can't cause Qt to load incompatible platform plugins and abort. An optional `plasmaSupport ? false` flag adding `stdenv.cc.cc.lib`, `qt6.qtwayland`, `kdePackages.plasma-integration`, and `kdePackages.breeze` (like `google-chrome` and `brave`) is also nice for KDE users.
- Disable built-in update checks / outdated-build prompts since Nix manages updates:
  ```nix
  --add-flags "--custom-update-server-url=about:blank"
  --add-flags "--simulate-outdated-no-au='Tue, 31 Dec 2099 23:59:59 GMT'"
  ```
- Exposing `commandLineArgs ? ""` (and optionally `enableWidevine ? false` symlinking `widevine-cdm`) would match the other Chromium-based browser packages in nixpkgs.
