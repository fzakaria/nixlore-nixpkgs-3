From: "commandodev" <commandodev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHCJS builds failing
Date: Wed, 30 Dec 2015 07:51:56 +0000
Message-ID: <12030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12030
X-GitHub-Login: commandodev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like ghcjs builds have been failing for a few days:

http://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.haskell.compiler.ghcjs.x86_64-linux

I'm getting errors like this:
```
Configuring ghcjs-0.2.0...
Setup: At least the following dependencies are missing:
aeson >=0.7 && <0.10,
haskell-src-exts ==1.16.*,
optparse-applicative ==0.11.*,
syb >=0.4 && <0.6
builder for ‘/nix/store/lqxxispgglfncfa59f2x6kry4vh9sg0f-ghcjs-0.2.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/0qn68lwrf0vffq0c30hkqkqrgqzybg3c-ghcjs-0.2.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/0qn68lwrf0vffq0c30hkqkqrgqzybg3c-ghcjs-0.2.0.drv’ failed
/home/ben/.nix-profile/bin/nix-shell: failed to build all dependencies
```
I think my error might be due to #10215 though.

Does anyone have a working `shell.nix` for GHCJS they can point me to?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12030
