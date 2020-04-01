From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Current ghc-8.8.3 has been corrupted in Hydra cache
Date: Wed, 01 Apr 2020 12:12:14 +0000
Message-ID: <83971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83971
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The downloaded store path for the current `master` version of `ghc-8.8.3` is corrupt. I guess the build has worked fine on Hydra, but then something went wrong while uploading the file. Just run

```
nix-store --verify-path --repair /nix/store/dhnspmn5hc312lm46a98w4n1bz27bp40-ghc-8.8.3 
```

to see what I mean. I had to re-build the compiler locally with `--option build-use-substitutes false` to recover from this issue. Can we fix that archive in the cache somehow?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83971
