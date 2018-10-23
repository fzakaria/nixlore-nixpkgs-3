From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway-beta: init at 1.0-beta1
Date: Tue, 23 Oct 2018 11:17:21 +0000
Message-ID: <48829.rc227342691@nixpkgs.nixlore.dev>
In-Reply-To: <48829.rc227339967@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev> <48829.rc227339967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829#discussion_r227342691
X-GitHub-Login: Synthetica9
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

It fails without it (last few lines of log):

```
Library pam found: YES
Library crypt found: YES
Native dependency libsystemd found: YES 239
Dependency libelogind found: NO
Library m found: YES
Library rt found: YES
Program git found: NO
Native dependency xcb found: YES 1.13.1
Program scdoc found: NO

meson.build:130:2: ERROR:  Problem encountered: git is required to make the version string

A full log can be found at /build/source/build/meson-logs/meson-log.txt
builder for '/nix/store/phhphsml185jdmz7f13yh3ic7xpcgb4k-sway-beta-1.0-beta.1.drv' failed with exit code 1
error: build of '/nix/store/phhphsml185jdmz7f13yh3ic7xpcgb4k-sway-beta-1.0-beta.1.drv' failed
```
