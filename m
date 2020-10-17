From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework iso boot: Use only grub2 and make it easer to add boot menu items
Date: Sat, 17 Oct 2020 07:28:50 +0000
Message-ID: <83585.r510958431@nixpkgs.nixlore.dev>
In-Reply-To: <83585@nixpkgs.nixlore.dev>
References: <83585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83585#pullrequestreview-510958431
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tested this change (on top of `nixos-unstable` @ 24c9b05ac53e) on ThinkPad T580 with both `Legacy boot only` and `UEFI only`:
1. `installer` option works with both modes (made sure that `/sys/firmware/efi` directory exist on `UEFI` and does not on `Legacy boot`), so that's great!
1. `copytoram` option doesn't boot on both `UEFI` and `Legacy boot` (see https://imgur.com/a/qx1JrDt).
1. `copytoram` option boots fine on 24c9b05ac53e.

I used `nix-build nixos -A config.system.build.isoImage -I nixos-config=nixos/modules/installer/cd-dvd/installation-cd-minimal.nix` to build iso image.
