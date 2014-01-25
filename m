From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can split objects be optional in Haskell compilation?
Date: Sat, 25 Jan 2014 09:47:11 +0000
Message-ID: <1586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1586
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `cabal.mkDerivation` enables split objects during compilation, which leads to smaller binaries but longer execution times. This is usually exactly what I want, but for local development I'd prefer faster build times. As a concrete example I have the directory structure:

```
projects/bar
projects/foo
```

Where `foo` depends on `bar`. Thus I would like `bar` to be built without split objects to speed up compilation time. cc @bennofs and @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1586
