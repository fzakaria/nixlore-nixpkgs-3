From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] ghcjsHEAD: possibly fix template-haskell issue
Date: Tue, 19 Sep 2017 10:07:07 +0000
Message-ID: <29564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29564
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building a Haskell package with GHCJS that uses Template Haskell sometimes results in a:

```
hPutBuf: resource vanished (Broken pipe)
```

See: https://github.com/ghcjs/ghcjs/issues/607

The latest commit on the ghc-8.0 branch of the ghcjs repo can potentially fix this.

Since https://github.com/ghcjs/ghcjs/pull/573 is still not merged I rebased that PR on the latest ghc-8.0 branch. I also rebased ghcjs-boot.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29564
base-commit: add7faf539a4bff2e8071000831b02bbb8742c11
