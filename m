From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchpatch doesn't notice changes to other arguments
Date: Tue, 16 Oct 2018 14:32:39 +0000
Message-ID: <48567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48567
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I wrote:

```nix
(pkgs.fetchpatch {
  name = "5446.patch";
  # TODO make URL stable
  url = "https://patch-diff.githubusercontent.com/raw/haskell/cabal/pull/5446.patch";
  sha256 = "15s612a241mn15ap5g7lcrphj1031nwbk0affyzk0q4l90rf8i25";
  # stripLen = 2; # strips of `a/Cabal/` (the nix derivation is already built from this subdir)
  includes = ["Cabal/*"];
})
```

After changing `includes = ["Cabal/*"];` to `includes = ["Cabal/asdfasdfasfd"];`, which should exclude all contents of the patch and trigger [this error](https://github.com/NixOS/nixpkgs/blob/88ae8f7d55efa457c95187011eb410d097108445/pkgs/build-support/fetchpatch/default.nix#L42), nothing happens (it doesn't rebuild the patch).

I suspect that the whole (filtered) patch output is accidentally captured by the `sha256` somehow.

## Technical details

* `nix-build (Nix) 2.0.4`
* nixpkgs commit 88ae8f7d55efa457c95187011eb410d097108445

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48567
