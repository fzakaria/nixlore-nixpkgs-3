From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why do we need a shebang in nix-prefetch-git?
Date: Thu, 26 Nov 2015 16:03:55 +0000
Message-ID: <11284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11284
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/nix-prefetch-git#L1

we have a /bin/sh shebang without explanation for its necessity. We were just bitten by it: we have a copy of the file with some extra modifications and on my NixOS system it behaved differently inside `nix-build` than on my colleague's non-NixOS system as `/bin/sh` means something else for both of us.

Can we just remove the shebang? I was told that by default (nix-provided) bash will be used to run the scripts in nix-build environment and if that's true, that's a free impurity we can remove.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11284
