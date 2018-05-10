From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.cryptohash-sha512: build fails (missing dependencies)
Date: Thu, 10 May 2018 18:53:26 +0000
Message-ID: <40296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40296
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Encountered this when trying to build `hocker` on master 558f4b3368b83844837fccd58e9e89490911a1b3 :

```
nix-build haskellPackages.hocker
...
Setup: Encountered missing dependencies:
tasty ==0.11.*, tasty-hunit ==0.9.*, tasty-quickcheck ==0.8.*
builder for '/nix/store/bjj0frchr3vql8nbypckplf0cnyamcng-cryptohash-sha512-0.11.100.1.drv' failed with exit code 1
cannot build derivation '/nix/store/fw1j83w05x1lm84vvhcd8v8is09sn5y6-hnix-0.5.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4qrmnlv4hmm19p5qmzlplv5m0dpcav3i-hocker-1.0.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4qrmnlv4hmm19p5qmzlplv5m0dpcav3i-hocker-1.0.5.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40296
