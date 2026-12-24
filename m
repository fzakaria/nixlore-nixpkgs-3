From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium-bin: init at 0.23.4.1
Date: Thu, 24 Dec 2026 04:12:35 +0000
Message-ID: <605069.rc5041849349@nixpkgs.nixlore.dev>
In-Reply-To: <605069.patch.a7239774287f@nixpkgs.nixlore.dev>
References: <605069@nixpkgs.nixlore.dev> <605069.patch.a7239774287f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605069#discussion_r5041849349
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

- Since `libqt6_shim.so` links against `qt6.qtbase`, prefix `QT_PLUGIN_PATH` with `${qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}` so a desktop session with a different Qt version can't cause Qt to load incompatible platform plugins and abort (see [`brave/make-brave.nix`](https://github.com/NixOS/nixpkgs/blob/1e69be93f90631933f1b6cb823bc985c152d2575/pkgs/applications/networking/browsers/brave/make-brave.nix#L317-L325)). An optional `plasmaSupport ? false` flag adding `stdenv.cc.cc.lib`, `qt6.qtwayland`, `kdePackages.plasma-integration`, and `kdePackages.breeze` (like [`google-chrome`](https://github.com/NixOS/nixpkgs/blob/1e69be93f90631933f1b6cb823bc985c152d2575/pkgs/by-name/go/google-chrome/package.nix#L274-L280)) is also nice for KDE users.
- Disable built-in update checks / outdated-build prompts since Nix manages updates (see [`google-chrome`](https://github.com/NixOS/nixpkgs/blob/1e69be93f90631933f1b6cb823bc985c152d2575/pkgs/by-name/go/google-chrome/package.nix#L272-L287)):
  ```nix
  --add-flags "--custom-update-server-url=about:blank"
  --add-flags "--simulate-outdated-no-au='Tue, 31 Dec 2099 23:59:59 GMT'"
  ```
- Exposing `commandLineArgs ? ""` (and optionally `enableWidevine ? false` symlinking `widevine-cdm`, like [`vivaldi`](https://github.com/NixOS/nixpkgs/blob/1e69be93f90631933f1b6cb823bc985c152d2575/pkgs/by-name/vi/vivaldi/package.nix#L214-L216)) would match the other Chromium-based browser packages in nixpkgs.
