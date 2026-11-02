From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bash: disable CoreFoundation in bundled gettext on darwin
Date: Mon, 02 Nov 2026 13:11:35 +0000
Message-ID: <565511.c6577994184@nixpkgs.nixlore.dev>
In-Reply-To: <565511@nixpkgs.nixlore.dev>
References: <565511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565511#issuecomment-6577994184
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102131135.f3g522nN-R7Y5RJ4ehmnrshN-CbVleQ8C42BuAIIKQ0@z>

The crash also shows up outside the Qt hooks on aarch64-darwin. Here are some
Hydra builds from 2026-10-21..29 (bash 5.3p9 on 26.05-darwin, 5.3p20 on unstable):

- btop-cuda, auto-fix-elf-files (CUDA's `autoAddDriverRunpath` hook, `isELF` loop): failed https://hydra.nixos.org/build/351525642
- whitesur-gtk-theme, its own `find | while read` loop calling `patchShebangs`, which calls `isScript` and does the same `LANG=C read`: failed https://hydra.nixos.org/build/350333850
- mkvtoolnix, audit-tmpdir.sh's classifier (`isELF`/`isScript`): still succeeded https://hydra.nixos.org/build/350233543

audit-tmpdir is in stdenv's defaultNativeBuildInputs, so most aarch64-darwin builds run it. Its classifier is a backgrounded subshell and nothing checks its status, so its crash doesn't fail the build. The `$TMPDIR` check can then pass without checking anything.

The foreground loops (wrap hooks, auto-fix-elf-files, package postPatch loops like whitesur's) are the ones that abort a build.

Qt failed cases:

- moonlight-qt (wrap-qt6): https://hydra.nixos.org/build/350315735
- kdsoap (wrap-qt6): https://hydra.nixos.org/build/350223705
- djview (wrap-qt5): https://hydra.nixos.org/build/350186278
- colmap (wrap-qt5): https://hydra.nixos.org/build/350711480

#542479 only patches the Qt 6 wrap hook, so it won't help wrap-qt5 (djview, colmap) or any of the non-Qt paths above. The `--disable-nls` fix covers all of these paths: rebuilding bash with that flag drops the CoreFoundation imports.

The 26.05 branch would additionally need a backport to fix btop-cuda and the other affected builds there.

Disclosure: drafted with AI assistance, I checked the Hydra links and reviewed the text.
