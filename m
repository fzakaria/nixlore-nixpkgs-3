From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boost155 broken on darwin/OSX
Date: Mon, 15 Aug 2016 15:34:40 +0000
Message-ID: <17759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17759
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since 2016-01-18 (see https://github.com/NixOS/nixpkgs/commit/a3dcb3051#commitcomment-15482351 ), boost-1.55.0 does not compile on x86_64-darwin.
### Steps to reproduce
```
$ bash <(curl http://hydra.nixos.org/build/30727396/reproduce)
```
or just try to build `nixpkgs.boost155`.
## Technical details
- System: OSX 10.11.6 (15G31)
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre88539.21df40f
## Relevant log output
```
clang -cc1as: error: unknown target triple 'unknown-apple-macosx10.7.0', please use -triple or -arch
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17759
