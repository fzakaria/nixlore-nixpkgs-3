From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] nixos/systemd-boot: boot counting and automatic fallback
Date: Wed, 24 Jun 2020 15:21:20 +0000
Message-ID: <84204.c648887522@nixpkgs.nixlore.dev>
In-Reply-To: <84204@nixpkgs.nixlore.dev>
References: <84204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84204#issuecomment-648887522
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I've found in that in the nixos test, we need to setup the profile links manually, instead of using `nix-env --profile ... --set ...` because the `regInfo` is not passed in the kernel parameters when `useEFIboot` is set to `true` in `qemu-vm.nix`, but I fail to see how to fix that without introducing a cyclic dependency. :confused:
