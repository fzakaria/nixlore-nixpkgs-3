From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildPackages should not know about the top-level targetPlatform
Date: Sun, 25 Feb 2018 13:58:50 +0000
Message-ID: <35543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35543
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently when cross-compiling, the `buildPackages` set sees the top-level `targetPlatform` and thus cross-compiling-aware toolchain components are built to target `targetPlatform` instead of `buildPlatform`. To get access to a `buildPlatform`-targeted version of the tool, you need to access `buildPackages.buildPackages` or, in the special case of cc, we have a hack to make `buildPackages.stdenv.cc` do the right thing.

Also, anything that checks `targetPlatform != buildPlatform` (which is now aliased to `stdenv.isCross`) will get the wrong answer inside `buildPackages`.

Semantically, it seems like `buildPackages` should be exactly the same package set you'd get if you weren't cross-compiling at all. Ideally we'd live in a world where all tools were like clang and didn't need specific advance target awareness, but for tools that do isn't this *exactly* what `targetPackages` is for? That is, shouldn't I take my build-native compiler from `buildPackages`, my cross-compiler from `targetPackages`, and my cross-compiled target-native compiler from `hostPackages`?

As an aside, those names are really unclear even though they are conventional. I'd expect `targetPackages` to be "packages that run on the target" and something like `crossPackages` to be the source of cross-compiling tools.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35543
