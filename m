From: "MaxOw" <MaxOw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fixed idris wrapper to make idris work with different backends.
Date: Sun, 28 Sep 2014 22:59:22 +0000
Message-ID: <4314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4314
X-GitHub-Login: MaxOw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When compiling with different backends idris needs access to other binaries from idris_plain e.g.:

```
idris --codegen javascript Test.idr -o Test.js
```

Idris would complain about no `idris-javascript` in the environment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4314
base-commit: 8e876eb39511bf5bc718b8f401bfa0a2393ba9a7
