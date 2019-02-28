From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Java: multiple variations to install zulu on darwin and linux
Date: Thu, 28 Feb 2019 23:14:31 +0000
Message-ID: <56549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56549
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There are different ways to install java (zulu edition) on darwin. one is common with linux (but doesn't compile currently due to a link to `alsaLib`): `pkgs/development/compilers/zulu` and another one that is specific to `darwin`: `pkgs/development/compilers/openjdk/darwin`.

I see that the recipes are quite different, but I don't get the point :

- Different versions are available (8 and 11 or 8 and 10 !?)
- As they are different, it is hard to switch between the variants (#23557)

Could we (I volunteer to help on that) try to merge or refactor the packages to avoid duplication, and maybe have an upgrade process that deals with the different variants?

Thanks

CC maintainers / authors: @nequissimus @fpletz @edwtjo @jerith666 @matthewbauer 

### Steps to reproduce

nix run nixpkgs.zulu8
nix run nixpkgs.zulu
nix run nixpkgs.openjdk (on darwin)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56549
