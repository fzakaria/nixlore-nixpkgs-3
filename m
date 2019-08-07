From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC too big for Hydra (aarch64 ATM)
Date: Wed, 07 Aug 2019 15:43:06 +0000
Message-ID: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master, `ghc.aarch64-linux`, [Hydra reports](https://hydra.nixos.org/build/98544476#tabs-summary):
> Output limit exceeded

and consequently we won't have any haskell packages for aarch64.

Yes, it's always been big and now we've apparently hit some limit, though I'm not even sure which part enforces it.  I suppose we want to just increase it, though it might be possible to slim ghc a bit, too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66277
