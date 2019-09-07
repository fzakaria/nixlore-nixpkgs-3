From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustCrate does not handle renames
Date: Sat, 07 Sep 2019 08:53:05 +0000
Message-ID: <68249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68249
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`buildRustCrate` and accompanying tools such as Carnix, does not handle renames in `Cargo.toml`. This is likely to become a more serious issue for users of `buildRustCrate` soon, since `rand` 0.7.0 uses a rename:

```
getrandom_package = { version = "0.1.1", package = "getrandom", optional = true }
```

In such cases, the right invocation of `rustc` adds an extern option like the following:

```
--extern getrandom_package=[...]/libgetrandom-[...].rlib
```

However, `buildRustCrate` with Carnix-generated files currently adds

```
--extern getrandom=[...]/libgetrandom-[...].rlib
```

This issue has been reported in the bug trackers of Carnix and crate2nix, but I thought it would be good to have an issue in the nixpkgs issue tracker in case people run into this issue.

https://nest.pijul.com/pmeunier/carnix/discussions/35
https://github.com/kolloch/crate2nix/issues/22

**To Reproduce**

1. Use carnix to generate nix files from a `Cargo.toml` that has `rand == 0.7` as a transitive dependency.
2. Build using `nix-build`

**Expected behavior**

The build succeeds, because it adds the correct `--extern` argument.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68249
