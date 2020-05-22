From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] tree-wide: use systemctl of running system
Date: Fri, 22 May 2020 12:47:18 +0000
Message-ID: <88492.c632673337@nixpkgs.nixlore.dev>
In-Reply-To: <88492@nixpkgs.nixlore.dev>
References: <88492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88492#issuecomment-632673337
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the check in `nixos/modules/services/hardware/udev.nix` doesn't know about `/run/current-system`. I assume other checks might fail too, if more of these patched udev rules land in `udev.packages`.

I taught `udevRules` how to resolve these references in https://github.com/NixOS/nixpkgs/pull/88607, PTAL.
