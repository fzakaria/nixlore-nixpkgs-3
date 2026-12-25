From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scroll: init at 1.12.22
Date: Fri, 25 Dec 2026 20:01:09 +0000
Message-ID: <544657.rc5056887900@nixpkgs.nixlore.dev>
In-Reply-To: <544657.patch.737959d79ea8@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev> <544657.patch.737959d79ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657#discussion_r5056887900
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225200109.gU7jYa-kA1IqzKW_9stgBFXmGLjh2V6zHJLLuNcO-Z4@z>

> diff --git a/pkgs/by-name/sc/scroll/package.nix b/pkgs/by-name/sc/scroll/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  withBaseWrapper ? true,
> +  extraSessionCommands ? "",
> +  withGtkWrapper ? false,
> +  extraOptions ? [ ], # E.g.: [ "--verbose" ]
> +  # Used by the NixOS module:
> +  isNixOS ? false,
> +
> +  enableXWayland ? true,

Build with `enableXWayland = false` fails

```
wlroots| Run-time dependency xcb-xinput found: YES 1.17.0
wlroots| Run-time dependency wayland-client found: YES 1.26.0
wlroots| Run-time dependency xwayland found: YES 26.1.0
wlroots| Dependency xcb for host machine found: YES 1.17.0 (cached)
wlroots| Run-time dependency xcb-composite found: YES 1.17.0
wlroots| Did not find CMake 'cmake'
wlroots| Found CMake: NO
wlroots| Run-time dependency xcb-ewmh found: NO  (tried pkg-config)
wlroots| Message: Install "xcb-ewmh" or pass "-Dxwayland=disabled".
wlroots| Required for Xwayland support.

wlroots| subprojects/wlroots/xwayland/meson.build:42:7: Exception: Dependency "xcb-ewmh" not found (tried pkg-config)

Subproject subprojects/wlroots is buildable: NO (disabling)
Run-time dependency wlroots-0.21 found: NO  (tried pkg-config and cmake)
Looking for a fallback subproject for the dependency wlroots-0.21

meson.build:49:10: ERROR: Subproject "subprojects/wlroots" required but not found.

A full log can be found at /build/source/build/meson-logs/meson-log.txt
```
