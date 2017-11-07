From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: how to use fetchgitLocal ?
Date: Tue, 07 Nov 2017 15:06:20 +0000
Message-ID: <31363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31363
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am trying to package tegaki https://github.com/tegaki/tegaki which contains lots of interdependant python packages. Nixos can only deal with one python package in develop mode at a time so the others must be installed differently (even though I edit them frequently). I don't want to use fetchgit on a local repository because then I would have to set the hash for modules I am currently debugging/updating to python3.
fetchgitLocal seemed ideal because it doesn't require the hash but it requires +x access for  nixbuild group to my home directory (and folder /home/teto/tegaki) and write access into the subsequent .git folder. Then it messes up with the .git folder writing its own objects so I have to fix permissions afterwards.
Seems like I am not the only one having the problem https://github.com/bnikolic/casanix/commit/dade8c3789f5fa6ebeba3c524bf9c4558dbefd2b

Any idea how to "install" all the local python modules from the tegaki clone ? while having only one in develop mode.

### Steps to reproduce

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31363
