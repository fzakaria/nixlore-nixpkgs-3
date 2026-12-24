From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium-bin: init at 0.23.4.1
Date: Thu, 24 Dec 2026 04:12:35 +0000
Message-ID: <605069.rc5041849338@nixpkgs.nixlore.dev>
In-Reply-To: <605069.patch.a7239774287f@nixpkgs.nixlore.dev>
References: <605069@nixpkgs.nixlore.dev> <605069.patch.a7239774287f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605069#discussion_r5041849338
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helium-bin/package.nix b/pkgs/by-name/he/helium-bin/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    cp -r ./* $out/lib/helium-bin/
> +    rm -f $out/lib/helium-bin/libqt5_shim.so
> +    ln -s $out/lib/helium-bin/helium-wrapper $out/bin/helium
> +    substituteInPlace $out/lib/helium-bin/helium-wrapper \
> +      --replace-fail 'export CHROME_VERSION_EXTRA="custom"' 'export CHROME_VERSION_EXTRA="NixOS"'
> +
> +    cp helium.desktop $out/share/applications/
> +    cp product_logo_256.png $out/share/icons/hicolor/256x256/apps/helium.png

A few packaging fixes from [`google-chrome`](https://github.com/NixOS/nixpkgs/blob/1e69be93f90631933f1b6cb823bc985c152d2575/pkgs/by-name/go/google-chrome/package.nix#L246-L255), [`brave`](https://github.com/NixOS/nixpkgs/blob/1e69be93f90631933f1b6cb823bc985c152d2575/pkgs/applications/networking/browsers/brave/make-brave.nix#L282-L285), and [`vivaldi`](https://github.com/NixOS/nixpkgs/blob/1e69be93f90631933f1b6cb823bc985c152d2575/pkgs/by-name/vi/vivaldi/package.nix#L203-L209):
- Upstream bundles `libvulkan.so.1`, which only searches `/usr/local/share:/usr/share` and won't discover NixOS Vulkan ICDs under `/run/opengl-driver`. Replace it with a symlink to `${lib.getLib vulkan-loader}/lib/libvulkan.so.1` and add `--prefix XDG_DATA_DIRS : "${addDriverRunpath.driverLink}/share"`.
- `helium-wrapper` exports `CHROME_WRAPPER` pointing to its own `/nix/store` path, which Chromium writes into generated PWA/web-app `.desktop` shortcuts (breaking them after upgrades). Replace `CHROME_WRAPPER` with `WRAPPER` in `helium-wrapper` and pass `--set CHROME_WRAPPER helium` in `gappsWrapperArgs`.
- Rewrite `Exec=helium` in `$out/share/applications/helium.desktop` to `Exec=$out/bin/helium` (and you can symlink `product_logo_256.png` instead of copying it).
