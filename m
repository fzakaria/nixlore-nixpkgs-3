From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcWithPackages now uses ghc-8.2.2 regardless of what package set it's called from
Date: Sun, 07 Jan 2018 00:57:40 +0000
Message-ID: <33547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33547
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell -p 'with import <nixpkgs> {}; pkgs.haskell.packages.ghc802.ghcWithPackages (p: [ p.wreq ])' --command 'ghc-pkg list | grep wreq && echo $?'
1
```
```
$ nix-build -E 'with import <nixpkgs> {}; pkgs.haskell.packages.ghc802.ghcWithPackages (p: [ p.wreq ])'
/nix/store/zcis4fhv0yaqacpj2zhlazd9zyxr7gaz-ghc-8.2.2-with-packages
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33547
