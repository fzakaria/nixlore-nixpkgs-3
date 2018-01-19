From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [WIP] Rust platform improvements
Date: Fri, 19 Jan 2018 05:26:44 +0000
Message-ID: <34034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34034
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables `rustPlatform` to build crates that have dependencies specified as git repositories. Previously, the cargo config file output of `cargo vendor` was being discarded in favor of a hardcoded config, which was missing the extra sections necessary for non-crates.io dependencies to work.

Unfortunately, this breaks every single `cargoSha256` in nixpkgs, which will be a huge pain to fix. Better ideas very welcome.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34034
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
