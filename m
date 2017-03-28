From: "adelbertc" <adelbertc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Haskell dependency when installing a haskellPackage
Date: Tue, 28 Mar 2017 05:09:01 +0000
Message-ID: <24398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24398
X-GitHub-Login: adelbertc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When installing [sarsi](https://hackage.haskell.org/package/sarsi) via `nix-env -f "<nixpkgs>" -iA haskellPackages.sarsi` it eventually terminates with
```
Configuring msgpack-1.0.0...
Setup: Encountered missing dependencies:
binary ==0.7.*
builder for ‘/nix/store/1bjf7530f09z1h4kc6ah4kfpb9yjfbjw-msgpack-1.0.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/ry54z948rm02yvr55904wqflqh2b68pi-sarsi-0.0.3.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ry54z948rm02yvr55904wqflqh2b68pi-sarsi-0.0.3.0.drv’ failed
```
I thought Nixpkgs automatically had all Hackage dependencies, so I'm a bit confused at the error message.

### Steps to reproduce
`nix-env -f "<nixpkgs>" -iA haskellPackages.sarsi`

## Technical details

* System: Mac OS X El Capitan 10.11.6
* Nix version: 1.11.7
* Nixpkgs version: 17.09pre104446.09c91f5

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24398
