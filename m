From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust rls 1.41 does not build on Darwin
Date: Sun, 23 Feb 2020 21:46:37 +0000
Message-ID: <80915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80915
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempting to build `rustPackages.rls`, after a fairly long compilation it aborts with:

```
  = note: ld: library not found for -lLLVM-9
          clang-7: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: could not compile `rls`.
```

Add `llvm_9` as a `buildInput` to the `rls` expression had no effect.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80915
