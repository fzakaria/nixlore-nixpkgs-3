From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `vterm` crashes Emacs if compiled with `imagemagick = unstable.imagemagickBig`
Date: Wed, 07 Aug 2019 20:23:41 +0000
Message-ID: <66295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66295
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On 19.03, `emacs-libvterm` crashes Emacs upon invoking `(require 'vterm)`. No reports are dumped to `.xsession-errors`.

**To Reproduce**
Steps to reproduce the behavior:
1. On 19.03, install `emacs.emacsWithPackages(p: with p; [ emacs-libvterm ])`
2. Open Emacs
3. Run `M-: (require 'vterm)`
4. Note that Emacs hard crashes immediately.

**Attempted workaround**

I tried installing a newer version of the package…
```
{ config, pkgs, ... }:
let
  vterm-src = pkgs.fetchFromGitHub {
    owner = "akermu";
    repo = "emacs-libvterm";
    rev = "99511023cfc5bb524e157914fe943ca450b89942";
    sha256 = "136h31bkdiqsdm6vgkb4566qzh090cgikjnny47gwqy6xyz5w2c0";
  };
  emacs-custom = (pkgs.stable1903.emacs.override {
    imagemagick = pkgs.unstable.imagemagickBig;
    srcRepo = true;
    withXwidgets = true;
  }).overrideAttrs (old: rec {
    name = "emacs-${version}${versionModifier}";
    version = "27.0.50";
    versionModifier = "-git";
    src = pkgs.fetchFromGitHub {
      owner = "emacs-mirror";
      repo = "emacs";
      rev = "0a5212b99666b9ba0543a62cdbb12ee0685820f3";
      sha256 = "038kasdll0332vdpyc29xlkdj801sivz3ssnyz0dqr3gcavpk5yv";
    };
    patches = [ ];
  });
  emacs-overrides = (self: super: rec {
    emacs-libvterm = super.emacs-libvterm.overrideAttrs (attrs: {
      src = vterm-src;
      buildInputs = attrs.buildInputs ++ (with pkgs; [ git curl ]);
    });
  });
  custom-emacs =
    ((pkgs.stable1903.emacsPackagesNgGen emacs-custom).overrideScope'
    emacs-overrides);
  custom-emacs-and-packages = custom-emacs.emacsWithPackages
    (p: with p; [ pdf-tools proof-general emacs-libvterm ]);
in {
  environment.systemPackages = [ custom-emacs-and-packages ];
}
```
…but the installation failed with `git clone` errors:
```
[ 16%] Performing download step (git clone) for 'libvterm'
Cloning into 'libvterm'...
fatal: unable to access 'https://github.com/neovim/libvterm.git/': Could not resolve host: github.com
Cloning into 'libvterm'...
fatal: unable to access 'https://github.com/neovim/libvterm.git/': Could not resolve host: github.com
Cloning into 'libvterm'...
fatal: unable to access 'https://github.com/neovim/libvterm.git/': Could not resolve host: github.com
-- Had to git clone more than once:
          3 times.
CMake Error at /build/source/build/libvterm-prefix/tmp/libvterm-gitclone.cmake:66 (message):
  Failed to clone repository: 'https://github.com/neovim/libvterm.git'
```

I know I'm doing something wrong here but I don't know what.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66295
