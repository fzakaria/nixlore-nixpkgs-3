From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic: do not propagate builds with `nix-support/propagated-build-inputs`
Date: Sun, 29 Mar 2020 10:13:44 +0000
Message-ID: <83667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83667
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
For static builds recursively all dependencies are needed. An adapter is now used that converts all `buildInputs` to `propagatedBuildInputs`. Using `propagatedBuildInputs` results in the file `$out/nix-support/propagated-build-inputs` causing a run-time dependency on all build-time dependencies.

With Python there is a similar kind of issue which is why there I am investigating a way that does not involve writing out that file.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83667
