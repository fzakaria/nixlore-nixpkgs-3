From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WebkitGTK/NVIDIA] Epiphany sometimes doesn't display websites
Date: Wed, 13 May 2020 15:54:44 +0000
Message-ID: <32580.c628083070@nixpkgs.nixlore.dev>
In-Reply-To: <32580@nixpkgs.nixlore.dev>
References: <32580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32580#issuecomment-628083070
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sort of the same problem here. epiphany starts, shows a blank white page, and as soon as the rendering of the browsed webpage starts, shows the dark-theme gray background (if dark theme is enabled).
Output on terminal, where i started epiphany with
```
% nix-shell -p epiphany --run epiphany
** (epiphany:1574): WARNING **: 17:42:14.258: Failed to search secrets in password schema: The name org.freedesktop.secrets was not provided by any .service files
Cannot create EGL context: invalid display (last error: EGL_SUCCESS)
Cannot get default EGL display: EGL_BAD_PARAMETER

% hwinfo --gfx #excerpt
  Model: "Intel Skylake GT2 [HD Graphics 520]"
  Vendor: pci 0x8086 "Intel Corporation"
  Device: pci 0x1916 "Skylake GT2 [HD Graphics 520]"

% nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.8, NixOS, 20.09.git.06bed535690M (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - nixpkgs: `/home/alab/ws/nixpkgs`
```
Maybe this is as simple as this thing is missing libGL, libEGL or so, i don't know.

-- edit
Forgot to mention i am on swaym wayland
