From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway: 1.2 -> 1.4, wlroots: 0.8.1 -> 0.10.0
Date: Sun, 26 Jan 2020 16:50:53 +0000
Message-ID: <76787.c578520606@nixpkgs.nixlore.dev>
In-Reply-To: <76787@nixpkgs.nixlore.dev>
References: <76787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76787#issuecomment-578520606
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NilsIrl normally/officially you can only update it system-wide (i.e. update the channel and `nixos-rebuild`). Using Sway from `nixos-unstable` on a system based on the stable channel is not really supported in general (it often works anyway, but might result in such problems/incompatibilities).

You could upgrade Mesa independently via setting `hardware.opengl.package` to an appropriate value (see `nixos/modules/hardware/opengl.nix`) but that could cause other problems. And there are also other hacks available (e.g. `$LD_LIBRARY_PATH`).
