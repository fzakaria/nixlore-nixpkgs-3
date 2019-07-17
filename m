From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: environment.memoryAllocator no longer sets LD_PRELOAD. How can it now be disabled for specific commands?
Date: Wed, 17 Jul 2019 20:34:44 +0000
Message-ID: <65000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65000
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Originally, the NixOS configuration option `environment.memoryAllocator.provider` worked by pointing the environment variable `LD_PRELOAD` at the chosen memory allocator library — in my case, `scudo`. I could disable this for a given command `foo` by running `LD_PRELOAD= foo` at the command line.

As of commit <https://github.com/NixOS/nixpkgs/commit/44b6999614477ef66684267b4473d8253d3c2f76>, this has been changed no longer to use the environment variable `LD_PRELOAD` but rather the file `/etc/ld-nix.so.preload`. Some searching of Google has not shown me any way to turn off this sort of preloading for a specific command. Is there such a way?

cc @joachifm

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.58-hardened, NixOS, 19.09pre185176.1036dc66416 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre185176.1036dc66416"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65000
