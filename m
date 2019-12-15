From: "sindikat" <sindikat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser on ubuntu core dump
Date: Sun, 15 Dec 2019 08:42:15 +0000
Message-ID: <66755.c565789069@nixpkgs.nixlore.dev>
In-Reply-To: <66755@nixpkgs.nixlore.dev>
References: <66755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66755#issuecomment-565789069
X-GitHub-Login: sindikat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem, but with the package [anki](https://nixos.org/nixos/packages.html?attr=anki&channel=nixpkgs-unstable&query=anki). I use Ubuntu 19.10. Freshly installed Nix. `nix-channel --list` returns `nixpkgs https://nixos.org/channels/nixpkgs-unstable`. Run from terminal, `anki` returns this:

    (process:3119): Gtk-WARNING **: 14:38:11.758: Locale not supported by C library.
    	Using the fallback 'C' locale.
    Gtk-Message: 14:38:11.854: Failed to load module "canberra-gtk-module"
    Gtk-Message: 14:38:11.854: Failed to load module "canberra-gtk-module"
    qt: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
    qt: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
    qt: Could not initialize GLX
    Aborted (core dumped)

Tried installing Ubuntu package `qt5-default` and then separately `qtwebengine5-dev`, didn't help. Tried installing Nix package `qt5.full`, didn't help. Rebooting doesn't change anything.
