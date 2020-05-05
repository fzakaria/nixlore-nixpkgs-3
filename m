From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: build with cryptsetup support, add cryptsetup generators
Date: Tue, 05 May 2020 17:55:34 +0000
Message-ID: <66856.rc420299434@nixpkgs.nixlore.dev>
In-Reply-To: <66856.patch.0a41d69968cc@nixpkgs.nixlore.dev>
References: <66856@nixpkgs.nixlore.dev> <66856.patch.0a41d69968cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66856#discussion_r420299434
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -168,12 +173,14 @@ in stdenv.mkDerivation {
>      export LC_ALL="en_US.UTF-8";
>      # FIXME: patch this in systemd properly (and send upstream).
>      # already fixed in f00929ad622c978f8ad83590a15a765b4beecac9: (u)mount
> -    for i in src/remount-fs/remount-fs.c src/core/mount.c src/core/swap.c src/fsck/fsck.c units/emergency.service.in units/rescue.service.in src/journal/cat.c src/shutdown/shutdown.c src/nspawn/nspawn.c src/shared/generator.c units/systemd-logind.service.in units/systemd-nspawn@.service.in; do
> +    for i in src/cryptsetup/cryptsetup-generator.c src/remount-fs/remount-fs.c src/core/mount.c src/core/swap.c src/fsck/fsck.c units/emergency.service.in units/rescue.service.in src/journal/cat.c src/shutdown/shutdown.c src/nspawn/nspawn.c src/shared/generator.c units/systemd-logind.service.in units/systemd-nspawn@.service.in; do

For readability it would be good if we start adding linebreaks here. We don't always must grow the lines.
