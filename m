From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gccemacs packaging
Date: Sat, 09 May 2020 15:58:27 +0000
Message-ID: <87400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87400
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the emacs world, recently there's been a lot of interest in trying to improve performance of elisp, including adding some threading support, adding `libjansson` for C JSON serialization/deserialization, etc.  One such project in this camp is `gccemacs`, which adds native compilation to elisp files with `libgccjit`:
http://akrl.sdf.org/gccemacs.html
https://lists.gnu.org/archive/html/emacs-devel/2019-11/msg01137.html

We now have a working `libgccjit` as of #75288, and I have a basic `gccemacs` working here in my NUR:
https://github.com/bhipple/nur-packages/blob/master/pkgs/gccemacs/default.nix

This appears much snappier than my previous emacs, but there are some issues for improvement.  This ticket will track some of them:

1. The deferred compilation of `.eln` files does not work for elpa/melpa packages provided by the system, since they are in the nix store and owned by `root`.  Investigate if there's a way to make the deferred `eln` compilation go into the user's `$XDG_CACHE_DIR`.  

2. When building the system packages, it would be nice to do AOT `eln` compilation on all the plugins when building the packages in Nix, like we currently do for `elc` files.  Investigate if there's a cmdline arg to build a package.  

3. This project is probably not appropriate to build into NixPkgs master itself until it gets into upstream emacs master, but I'd like to integrate it with https://github.com/nix-community/emacs-overlay so users can use it in their NUR overlays easily.

4. I'd like to setup `cachix` for pre-compiled binaries.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87400
