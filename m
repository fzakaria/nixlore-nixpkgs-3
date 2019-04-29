From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hardware.deviceTree: new module
Date: Mon, 29 Apr 2019 23:12:50 +0000
Message-ID: <60422.rc279572185@nixpkgs.nixlore.dev>
In-Reply-To: <60422.patch.28cf80acf8ef@nixpkgs.nixlore.dev>
References: <60422@nixpkgs.nixlore.dev> <60422.patch.28cf80acf8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60422#discussion_r279572185
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/device-tree.nix b/pkgs/os-specific/linux/device-tree.nix
> @@ -0,0 +1,28 @@
> +{ stdenvNoCC, dtc, findutils, raspberrypifw }:

Somewhat related to @artemist's comment:

Nothing in `pkgs/os-specific/linux/` is directly at the root, everything ends up in sub-folder. The generic tooling implementation (`applyOverlays`) would be fine in `default.nix` in that sub-folder.

Additionally, the `kernel` folder can be used as an inspiration, where `linux-rpi.nix` provides the kernel for the raspberry pi family. The raspberry pi foundation's device tree things could be found under `pkgs/os-specific/linux/device-tree/raspberrypi.nix` for example.
