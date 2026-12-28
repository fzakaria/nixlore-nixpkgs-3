From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: drop redundant initrd-switch-root deps
Date: Mon, 28 Dec 2026 02:32:43 +0000
Message-ID: <600011.c8136821738@nixpkgs.nixlore.dev>
In-Reply-To: <600011@nixpkgs.nixlore.dev>
References: <600011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600011#issuecomment-8136821738
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know what this means, these paths don't mean anything on NixOS.

In stage 1, `/bin` and `/sbin` get symlinked to `initrdBinEnv`, which gets placed at `/usr/bin`:

https://github.com/NixOS/nixpkgs/blob/2edfb40b15f36a10c920a30aac80fe8c5c09c3bf/nixos/modules/system/boot/systemd/initrd.nix#L175-L179

So `DefaultEnvironment` makes them available on the service $PATH already:

https://github.com/NixOS/nixpkgs/blob/2edfb40b15f36a10c920a30aac80fe8c5c09c3bf/nixos/modules/system/boot/systemd/initrd.nix#L567
