From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildRustPackage: introduce --no-merge-sources
Date: Fri, 12 Oct 2018 15:03:42 +0000
Message-ID: <48274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48274
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update for cargo-vendor is needed to get access to the `--no-merge-sources` flag.
The other commit just exposes the flag for the builder, with the necessary changes to make it work.
Should close #30742.

The core problem in my understanding is that in the rust packaging world a crate can be referenced
by it's source, name and version. Sources are for example, the `crates.io` registry or a git repository containing a rust crate. `cargo-vendor` downloads a dependency closure for a crate to a local directory and while doing so tries to merge it into a single source. Since different sources can contain a crate with the same name and version and need not agree about what it is, this can not always work. This is the source of the `found duplicate version` error some people encounter when trying to package a crate. `--no-merge-sources` just keeps crates apart depending on the source. For backwards compatibility reasons (i think) this isn't the default in `cargo-vendor` and unless we want to fix the hashes for all rust packages using `buildRustPackage` in `nixpkgs` we probably do not want to make it the default either.

I choose the names like `cargoVendorNoMergeSources` rather mechanical and am not opinionated about them.

Can be used like this:
```nix
rustPlatform.buildRustPackage {
  # ...
  cargoVendorNoMergeSources = true;
  # ...
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48274
base-commit: 7969b9ed3ce1b1792e7a59845364e2f3c2134bbb
