From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add Visual Studio Code editor
Date: Thu, 31 Mar 2016 23:40:54 +0000
Message-ID: <14354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14354
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a code editor, developed by Microsoft.
There's already [syntax highlighting for nix in vscode](https://www.reddit.com/r/NixOS/comments/3vc9nf/nix_language_syntax_coloring_for_visual_studio/), but the `vscode` package itself is missing.

I got it working, but there are multiple alternatives how to package it:
- download the binary directly, patchelf it, license = MS's unfree license
- download the sources, compile them, during which the binary dependency `electron` is downloaded by their install script, patchelf the `electron` dependency, license = MIT
- download the sources, compile them, adapt their install script to use `electron` from the nixpkgs repository (which is compiled itself, need to change the nixpkgs `electron` expression to do patchelf instead of `wrapProgram` with `LD_LIBRARY_PATH`), license = MIT
  Problem: `vscode` requires specific `electron` version - have a separate `electron-vscode` expression for that?

Wrapping `electron` with `LD_LIBRARY_PATH` env var is not possible, since `vscode` and `electron` modify the user environment (see [https://github.com/Microsoft/vscode/issues/1033](https://github.com/Microsoft/vscode/issues/1033)).
For licensing terms, see [license explanation](https://github.com/Microsoft/vscode/issues/60#issuecomment-161792005).
One (major) drawback of the FOSS version is that the [extension manager is missing](https://github.com/Microsoft/vscode/issues/2647), which lets you conveniently install additional plugins. However, it can be easily enabled, by modifying a configuration file. Seems like that is [allowed for the FOSS version](https://github.com/Microsoft/vscode/issues/1557#issuecomment-173449135).

Which alternative to choose? Is there another?

Patchelf looks something like this:
``` sh
patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) --set-rpath /nix/store/<hash>-env-atom/lib64:/nix/store/<hash>-env-atom/lib:/run/opengl-driver/lib:/run/opengl-driver-32/lib:/path/to/root/of/binary /path/to/root/of/binary/code
```
For `atom-env`, refer to [`electron`'s nix expression](https://github.com/NixOS/nixpkgs/blob/7941e1c457a730e989c5cbb26a793d381dfeab81/pkgs/development/tools/electron/default.nix).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14354
