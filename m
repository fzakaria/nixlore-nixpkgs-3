From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Required NixOS packages to build wine from source
Date: Wed, 09 Nov 2016 18:51:35 +0000
Message-ID: <20283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20283
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a WinTV USB stick from Hauppauge and would like to get the software running on NixOS. Apparently there should be a fix for it in the latest Wine version. I downloaded wine and have been able to resolve some package dependencies such as flex and bison. Now configure complains about this:

"...
checking for X... no
configure: error: X 64-bit development files not found. Wine will be built
without X support, which probably isn't what you want. You will need
to install 64-bit development packages of Xlib/Xfree86 at the very least.
..."

I did add xorg.libX11 and libx86 but that did not resolve the problem.

### Steps to reproduce

Clone latest wine from git repository and build with:
Add the packages wine, bison and flex to configure.nix and run nixos-rebuild switch

In wine source folder, run:
./configure --prefix ~/bin --enable-win64

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
16.09.953.96f9c3a (Flounder)
* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.4
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"16.09.953.96f9c3a"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20283
