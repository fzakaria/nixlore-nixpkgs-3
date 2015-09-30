From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide the package versions in `ghcjs-boot` to GHC as well
Date: Wed, 30 Sep 2015 01:58:33 +0000
Message-ID: <10147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10147
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ghcjs-boot` uses its own versions of [several packages](https://github.com/ghcjs/ghcjs-boot/tree/master/boot). When working on a project using both GHC and GHCJS it would be good to be able to use the exact same versions of these packages across both halves of the project. This is currently not possible because `nixpkgs` just [hands off](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-ghcjs.nix#L16) responsibility for those packages to `ghcjs`, so there is no way to access their derivations.

I don't think it's as simple as going through and adding the derivations to [configuration-ghcjs.nix](pkgs/development/haskell-modules/configuration-ghcjs.nix), though - changing the derivations from `null` to an actual derivation seems like it would cause problems on the GHCJS side of things. I'm not sure how this could be solved, but it would be great if we could get something going!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10147
