From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging for Gnome Games (libretro frontend)
Date: Sun, 08 Dec 2024 03:59:52 +0000
Message-ID: <68863.c2525406434@nixpkgs.nixlore.dev>
In-Reply-To: <68863@nixpkgs.nixlore.dev>
References: <68863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68863#issuecomment-2525406434
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get Highscore running [here](https://github.com/chuangzhu/nixpkgs-gnome-apps/blob/master/pkgs/highscore.nix). You can try it using `nix --extra-experimental-features 'nix-command flakes' run github:chuangzhu/nixpkgs-gnome-apps#highscore-with-all-cores`.

![Highscore running mGBA core](https://github.com/user-attachments/assets/ded1dab4-03ee-4e8e-b729-48eba0595a40)

Here are some findings:

* The previous codebase of Highscore (["Highscore 1"](https://gitlab.gnome.org/World/highscore/-/tree/pre-rewrite)) is renamed from GNOME Games, but the current version (["Highscore 2"](https://gitlab.gnome.org/World/highscore)) is rewritten from scratch. There used to be a stable release 40.0 for "Highscore 1". There are no stable releases for "Highscore 2" yet.
* "Highscore 2" isn't using Libretro cores. The author made an interface called [`libhighscore`](https://github.com/chuangzhu/nixpkgs-gnome-apps/blob/master/pkgs/libhighscore.nix) and forked [many cores](https://gitlab.gnome.org/World/highscore/-/tree/main/flatpak/cores) to [add integrations to `libhighscore`](https://github.com/alice-mkh/mgba/blob/0c719d3ca21b10fc7228231f9ce796c4d7df6a6b/CMakeLists.txt#L71), which means we cannot reuse the existing `pkgs.libretro` packages.
* "Highscore 2" finds `libhighscore` cores under `$out/lib/highscore/cores/` in the same Nix output. To make it extensible within Nix, I [patched](https://github.com/chuangzhu/nixpkgs-gnome-apps/blob/master/pkgs/cores-dir-from-argv0.patch) it to look under `dirname(argv[0])/../lib/highscore/cores`.
* The latest git revision of Highscore is targeting unstable versions of `libmanette` and `libadwaita`. IDK when I can upstream it to Nixpkgs.
