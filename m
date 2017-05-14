From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] awesome: Allows awesome to load svg images.
Date: Sun, 14 May 2017 21:25:14 +0000
Message-ID: <25787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25787
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Awesome can load SVG images, just like it can do PNG, through gdk.
> 
> The support for SVG images through GDK needs librvsg.
> 
> This commits adds the plumbing necessary in the wrapper that makes
> awesome be able to load SVG images.
> 
> Without this, awesome will not load SVG images. The related error message is:
> 
>  > Couldn't recognize the image file format for file
> 
> Which comes from gdk.

###### Motivation for this change

My `awesome` configuration uses SVG images. Awesome does support SVG images. Adding librsvg as an input and the GDK thing to the wrapper makes it work.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25787
base-commit: 3d79d8c28b3ff0326f14257fd431df4b0c10bb5b
