From: "duane" <duane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ruby source checksum mismatch on OS X
Date: Tue, 17 Jan 2017 23:58:14 +0000
Message-ID: <21963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21963
X-GitHub-Login: duane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cannot install ruby 2_2_5


### Steps to reproduce
    nix-env -i ruby-2.2.5 
    ...
    building path(s) ‘/nix/store/mkd1xgqvrjmc1xmx9jcmbwdr5028h70y-CF-osx-10.9.5’
    cannot build derivation ‘/nix/store/c4wb04p6bbsbm8bhhmajvkb10k2qk70n-eap8021x-osx-10.11.6.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/jasgqiasg77xxzmhl2g1kxphxpgfbj6m-configd-osx-10.8.5.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/k7mqqnbf75r90azml1a5hqlcwdnwi288-python-boot-2.7.12.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/kjvblcfrbi82mh27nrjc8863fan16h93-llvm-3.7.1.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/cnk34na38g7r74lgbbnk1qm30vdik6mp-stdenv-darwin.drv’: 1 dependencies couldn't be built
    killing process 72876
    cannot build derivation ‘/nix/store/xh33z7b3dkw5gsq3x5j9jjd3y03s12di-stdenv-darwin.drv’: 1 dependencies couldn't be built
    cannot build derivation ‘/nix/store/da4iwi8s3p9ahq445jgkb7gzl7pfsg8x-ruby-2.2.5.drv’: 1 dependencies couldn't be built
    error: build of ‘/nix/store/da4iwi8s3p9ahq445jgkb7gzl7pfsg8x-ruby-2.2.5.drv’ failed

I'm guessing either a) the hash is just flat out wrong or b) apple updated their source without updating the version. Either way, it leaves me unable to use nix to build any software on my computer.

## Technical details

* System: mac os 10.12.2
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: 2723b3b0dac5fdd0f01dd6fd3a8920e5ec2ce6ae

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21963
