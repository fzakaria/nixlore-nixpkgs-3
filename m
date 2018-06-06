From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Wed, 06 Jun 2018 08:30:21 +0000
Message-ID: <41165.rc193331995@nixpkgs.nixlore.dev>
In-Reply-To: <41165.rc193124185@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev> <41165.rc193124185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#discussion_r193331995
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu-test/default.nix b/pkgs/applications/virtualization/qemu-test/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, runCommandCC, qemu, pkgconfig, ffmpeg_3, zlib }:
> +
> +(qemu.override {
> +  hostCpuOnly = true;
> +}).overrideAttrs (drv: {

@edolstra: So would you instead recommend duplicating the Nix expression for QEMU? The attributes that are overridden here are only `patches` and `postPatch`, which should hardly break `qemu-test`. Apart from that even if it *does* break it, the fix should be easy enough. If we'd duplicate the expression an update on QEMU wouldn't break `qemu_test` but changes are high that `qemu_test` lags behind.
