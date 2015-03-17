From: "miguel-negrao" <miguel-negrao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell hosc
Date: Tue, 17 Mar 2015 21:33:05 +0000
Message-ID: <6864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6864
X-GitHub-Login: miguel-negrao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps I'm doing something wrong, but I can't seem to build hosc. I'm trying from a clone of the github nixpkgs on which I did a 'git pull' just now:

```
nix-build ~/Development/Haskell/nix/nixpkgs --option extra-binary-caches http://hydra.nixos.org --option extra-binary-caches http://hydra.cryp.to -A haskellngPackages.hosc

...
Dependency binary -any: using binary-0.7.1.0
...

[ 6 of 20] Compiling Sound.OSC.Coding.Decode.Binary ( Sound/OSC/Coding/Decode/Binary.hs, dist/build/Sound/OSC/Coding/Decode/Binary.o )

Sound/OSC/Coding/Decode/Binary.hs:88:23: Not in scope: ‘G.isolate’
builder for ‘/nix/store/qijllhq8d4gb099mb5vcc14j8nb1y92v-haskell-hosc-0.15.drv’ failed with exit code 1
```

It is using the wrong version of the 'binary' package, I think. I don't understand why since in  nixpkgs/pkgs/top-level/haskell-packages.nix it has

```
 hosc = callPackage ../development/libraries/haskell/hosc {
    binary = self.binary_0_7_2_2;
     dataBinaryIeee754 = self.dataBinaryIeee754.override { binary = self.binary_0_7_2_2; };
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6864
