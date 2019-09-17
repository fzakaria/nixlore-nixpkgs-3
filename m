From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustCrate does note set CARGO_FEATURE_<name>
Date: Tue, 17 Sep 2019 18:31:13 +0000
Message-ID: <68978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68978
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Cargo sets `CARGO_FEATURE_<name>`, as described in:

https://doc.rust-lang.org/cargo/reference/environment-variables.html#environment-variables-cargo-sets-for-build-scripts

Some crates uses these environment variables in their build scripts, such as `openblas-src`:

https://github.com/blas-lapack-rs/openblas-src/blob/4e22901068851a7db29550ae6886d0948fc30c2a/build.rs#L7

**Expected behavior**

`CARGO_FEATURE_<name>` is set in the same manner as in Cargo.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: buildRustCrate
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68978
