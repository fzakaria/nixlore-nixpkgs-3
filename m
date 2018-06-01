From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add missing ios triples to bfd
Date: Fri, 01 Jun 2018 17:18:53 +0000
Message-ID: <41368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41368
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the [new triples](https://github.com/NixOS/nixpkgs/blob/master/lib/systems/examples.nix#L97) for iPhoneSimulator builds currently fails on `binutils`, that is

```
`nix-build --show-trace  -E '(import ./. { system = "x86_64-darwin"; crossSystem = { config = "x86_64-apple-ios"; useiOSPrebuilt = true; sdkVer = "10.2"; isiPhoneSimulator = true; }; }).hello'`
```
yields
```
checking linker --as-needed support... no
*** BFD does not support target x86_64-apple-ios.
*** Look in bfd/config.bfd for supported targets.
make[1]: *** [Makefile:2667: configure-bfd] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-x86_64-apple-ios-binutils-2.30.drv-0/binutils-2.30'
make: *** [Makefile:878: all] Error 2
builder for '/nix/store/k7vqw9fw35917fb7yf3qkg1dh877s8lw-x86_64-apple-ios-binutils-2.30.drv' failed with exit code 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41368
base-commit: e864247f08be32197953b7da5ba5c0626068e9a2
