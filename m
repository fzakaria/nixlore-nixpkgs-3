From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk/icons: (re)build icon theme caches
Date: Sat, 17 Nov 2018 10:54:05 +0000
Message-ID: <48116.c439607867@nixpkgs.nixlore.dev>
In-Reply-To: <48116@nixpkgs.nixlore.dev>
References: <48116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48116#issuecomment-439607867
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, _for now_ I pushed the approximation via `xserver.enable`.

Wayland probably works on NixOS.  Quartz and win32 are irrelevant for Nix**OS**; mir and broadway seem unlikely in this context.

#### Config design

Perhaps we need some profile or explicit option for most common "headless vs. desktop" code, but I'm afraid that needs more time to design and discuss, and perhaps it also needs nontrivial changes (possibly backwards incompatible).

There's `nixos/modules/config/xdg/*` which pulls `shared-mime-info` and `desktop-file-utils`, there's been some discussion around udisks.  I expect that the two most common use cases of NixOS are (1) pure server, i.e. non-interactive, no need for any X or XDG, and (2) desktop/workstation which might _additionally_ provide server-like functions, i.e. you do want graphical display, all XDG, etc.  Our default ATM is halfway, and that seems bad &ndash; we do not enable X (nor wayland) by default and yet we pull XDG utilities and don't use `noXlibs`.
