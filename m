From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Tue, 05 Jun 2018 15:46:27 +0000
Message-ID: <41165.rc193124185@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#discussion_r193124185
X-GitHub-Login: edolstra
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

`overrideAttrs` considered harmful.
