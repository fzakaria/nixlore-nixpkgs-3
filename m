From: "kellino" <kellino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Agda unable to compile base library
Date: Tue, 22 Aug 2017 13:15:48 +0000
Message-ID: <28466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28466
X-GitHub-Login: kellino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I've just started using nixos, and so far everything is working perfectly apart from Agda. I see that previous issues, #15617 and #15306 concerned compilation of the stdlib and agdaPrelude, but I cannot get Agda to compile anything at all. Even for a simple file, not dependent on any libraries, I get the following error message:

``
/nix/store/26hl2dmpk05m5bgybvp42686rfmcgzl8-Agda-2.5.2-data/share/ghc-8.0.2/x86_64-linux-ghc-8.0.2/Agda-2.5.2/lib/prim/Agda/Primitive.agdai:
openBinaryFile: permission denied (Read-only file system)
``

Looking in this directory tells me that Agda has not been able to compile its base libraries as it is unable to write its *.agdai files in the directory. I've no idea how to solve this. I've tried both installing via my configuration.nix and also using nix-env. Neither seems to make a difference. I have GHC installed only via nix-env.

### Steps to reproduce
nix-env -f "\<nixpkgs\>" -iA haskellPackages.Agda
agda emptyFile.agda

## Technical details
* System: 17.09pre112899.129f8d7e99 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: "17.09pre112899.129f8d7e99"
* Sandboxing enabled: true

Any help would be much appreciated!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28466
