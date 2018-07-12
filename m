From: "AesaKamar" <AesaKamar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell Stack fails to build: Clang argument list too long
Date: Thu, 12 Jul 2018 20:50:29 +0000
Message-ID: <43435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43435
X-GitHub-Login: AesaKamar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Building Haskell Stack failed. 
The correct project and version was found successfully and a derivation was attempted 
```
installing 'stack-1.7.1'
these derivations will be built:
  /nix/store/basxhbqyvzx48zqqylgxmgpaafrcczy1-stack-1.7.1.drv
```

However the build failed with
```
/nix/store/ckq71kkymh1ji2b44xn80wmr7fmi6wr5-clang-wrapper-5.0.2/bin/cc: line 183: /nix/store/bcl9zj60h52p47dy85s326mdrqx52417-clang-5.0.2/bin/clang: Argument list too long
`cc' failed in phase `Linker'. (Exit code: 126)
builder for '/nix/store/basxhbqyvzx48zqqylgxmgpaafrcczy1-stack-1.7.1.drv' failed with exit code 1
```


### Steps to reproduce
`$ nix-env --install stack`


## Technical details

`$ nix-shell -p nix-info --run "nix-info -m"` results: 
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.6.0, macOS 10.13.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(aesa): `"nixpkgs-18.09pre145775.1539167d215"`
 - channels(root): `"nixpkgs-18.09pre138170.7ab91da9299"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43435
