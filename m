From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add option to enable ozone (for Wayland)
Date: Tue, 24 Mar 2020 14:24:27 +0000
Message-ID: <82919.rc397191921@nixpkgs.nixlore.dev>
In-Reply-To: <82919.patch.b3e1a1bbbb5b@nixpkgs.nixlore.dev>
References: <82919@nixpkgs.nixlore.dev> <82919.patch.b3e1a1bbbb5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82919#discussion_r397191921
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -264,6 +271,16 @@ let
> [...]
> +      ozone_platform_wayland = true;
> +      ozone_platform_x11 = true;
> +      ozone_auto_platforms = false;
> +      use_xkbcommon = true;
> +      use_glib = true;
> +      use_system_libwayland = true;
> +      use_system_minigbm = true;
> +      use_system_libdrm = true;

Does `system_wayland_scanner_path = "${wayland}/bin/wayland-scanner"` work (instead of using `substituteInPlace` above)?

Also based on the [documentation](https://source.chromium.org/chromium/chromium/src/+/80.0.3987.149:docs/ozone_overview.md?originalUrl=https:%2F%2Fcs.chromium.org%2F) we might also want `use_gtk=true`.
