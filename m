From: "BenBals" <BenBals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: 4.1.2 -> 4.1.3
Date: Thu, 02 May 2019 10:13:23 +0000
Message-ID: <60740.c488620616@nixpkgs.nixlore.dev>
In-Reply-To: <60740@nixpkgs.nixlore.dev>
References: <60740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60740#issuecomment-488620616
X-GitHub-Login: BenBals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails on Linux nixos-beb 4.19.34 #1-NixOS SMP Fri Apr 5 20:33:17 UTC 2019 x86_64 GNU/Linux:

But ffmpeg still runs. I don't know why or how.

```
beb@nixos-beb ~/c/nixpkgs> nix-review pr 60740
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/60740/head:refs/nix-review/1
remote: Enumerating objects: 48, done.
remote: Counting objects: 100% (36/36), done.
remote: Compressing objects: 100% (11/11), done.
Unpacking objects: 100% (18/18), done.
remote: Total 18 (delta 13), reused 9 (delta 6), pack-reused 0
From https://github.com/NixOS/nixpkgs
   cd5b868a11f..c2ac3f9f013  master               -> refs/nix-review/0
 + ac843c34bbe...cb8b3e034bb refs/pull/60740/head -> refs/nix-review/1  (forced update)
$ git worktree add /home/beb/.cache/nix-review/pr-60740/nixpkgs c2ac3f9f013f85153c435a1ac1cbd2f80acb7556
Preparing worktree (detached HEAD c2ac3f9f013)
HEAD is now at c2ac3f9f013 Merge pull request #60708 from r-ryantm/auto-update/pure-ftpd
$ nix-env -f /home/beb/.cache/nix-review/pr-60740/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit cb8b3e034bb1b753727e268a469bf9a73dcab9d4
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/beb/.cache/nix-review/pr-60740/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --max-jobs 8 --option build-use-sandbox true -f /home/beb/.cache/nix-review/pr-60740/build.nix
builder for '/nix/store/zm48faibs45a34rrmqr3z1mrvcgyi773-env.drv' failed with exit code 1; last 10 log lines:
  no Makefile, doing nothing
  glibPreInstallPhase
  installing
  glibPreFixupPhase
  post-installation fixup
  shrinking RPATHs of ELF executables and libraries in /nix/store/wbsiy48x8530i3l1l63mck7rhpa2f6zy-env
  strip is /nix/store/6yjpyqkx6d9k5f2s2g8h9kz40q6rz1yx-binutils-2.31.1/bin/strip
  patching script interpreter paths in /nix/store/wbsiy48x8530i3l1l63mck7rhpa2f6zy-env
  checking for references to /build/ in /nix/store/wbsiy48x8530i3l1l63mck7rhpa2f6zy-env...
  mkdir: cannot create directory '/nix/store/wbsiy48x8530i3l1l63mck7rhpa2f6zy-env': Not a directory
[31 built (1 failed), 434 copied (1104.5 MiB), 275.0 MiB DL]
error: build of '/nix/store/zm48faibs45a34rrmqr3z1mrvcgyi773-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/60740
27 package were build:
bino3d bomi curseradio deepin.deepin-movie-reborn ffmpeg_4 gnome-mpv kodi-cli lollypop mopidy-youtube mpc-qt mpv mpv-with-scripts persepolis plex-media-player pulseaudio-modules-bt python27Packages.av python27Packages.mpv python27Packages.pafy python27Packages.youtube-dl python37Packages.av python37Packages.mps-youtube python37Packages.mpv python37Packages.pafy youtubeDL sway waybar wlroots
```
