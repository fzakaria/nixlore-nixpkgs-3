From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use disable-default-paths for hmatrix Haskell package once that flag has landed
Date: Fri, 03 Mar 2017 16:43:28 +0000
Message-ID: <23453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23453
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/albertoruiz/hmatrix/pull/219

So far, using hmatrix made build problems because it hardcoded some paths like `/usr` when openblas is used, such as:

```
impure path `/dont/hardcode/paths/lib/openblas/lib' used in link
collect2: error: ld returned 1 exit status
```

The linked PR adds a cabal flag `disable-default-paths`, off by default, that allows disabling this.

nixpkgs should set this flag once it has landed, replacing the workaround so far [here](https://github.com/NixOS/cabal2nix/blob/3de0b842700dceff35ab18ace96c58d301bc3b04/src/Distribution/Nixpkgs/Haskell/FromCabal/PostProcess.hs#L82).

CC @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23453
