From: "stevenzeck" <stevenzeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Atom builds broken in CI environment
Date: Thu, 28 Jun 2018 15:24:01 +0000
Message-ID: <42730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42730
X-GitHub-Login: stevenzeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
We've had issues with building atom-beautify since https://github.com/NixOS/nixpkgs/commit/2ad8e9a9782f8b208b4dc666b7e773e951f8d5e7.  This happens now in both Atom and Atom Beta channels.

Error for Atom:  `/nix/store/sl9zydhs79kaf5vs2fas4ig571shcrx5-atom-beta-1.29.0-beta0/bin/.atom-beta-wrapped: line 130: /tmp/atom-build/Atom/atom: No such file or directory`

Error for Atom Beta:  `/nix/store/y2pi0nfg6rdda9w92pnh1c8nc1jf9vik-atom-1.28.0/share/atom/atom: error while loading shared libraries: libgtk-3.so.0: cannot open shared object file: No such file or directory`


### Steps to reproduce
1. Clone https://github.com/Glavin001/atom-beautify
2. Setup Travis CI for your fork
3. Run Travis CI

or

1. Run a Docker image for nix
2. Clone and checkout master from https://github.com/Glavin001/atom-beautify
3. Install atom and atom-beta
4. Run `sh build-package.sh`

Last successful beta/stable build:  https://travis-ci.org/Glavin001/atom-beautify/builds/382822648
Last successful stable build:  https://travis-ci.org/Glavin001/atom-beautify/builds/393885921
Both failed:  https://travis-ci.org/Glavin001/atom-beautify/builds/394802214

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42730
