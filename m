From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stripping in stdenv should not ignore errors
Date: Tue, 23 Dec 2014 16:50:56 +0000
Message-ID: <5447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5447
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignoring errors is a source of non-determinism. E.g. if the disk is full:

```
strip:/nix/store/8zwj00xk91rl30g532pq00xvvnkvm58d-opencollada-1.3-18da7f4109a8eafaa290a33f5550501cc4c8bae8/lib/opencollada/steBji1n: No space left on device
strip: cannot create tempdir for archive copying (error: No space left on device)
```

after which the build succeeds, but with a different result than if the disk had not been full.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5447
