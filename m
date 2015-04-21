From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] Add support for Rust / Cargo packaging
Date: Tue, 21 Apr 2015 18:03:23 +0000
Message-ID: <7501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7501
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I mentioned in a comment in #4568, I continued working on Rust packaging starting from where @madjar left off.

This took me a lot longer and it was a lot harder and hackier than I thought. It's not in a completely finished and polished state, but at least it seems to work now. It allows Nix to build cargo'ed Rust programs with a minimum of fuss, including `cargo` itself, and it should work in a deterministic way.

Note that the `fetch-cargo-deps` script is probably not very robust yet with respect to git checkouts.
Specifically, I have not tested building a Rust program that has a git dependency whose repository has submodules (I would be surprised if this worked without some additional fixes). If anyone has an example of such a program, please let me know and I will fix the script.

As @madjar had mentioned, it would be nice to add a `nix-prefetch-cargo` script and documentation, but even in this state I think it would already be useful to anyone who wants to build Rust programs.

A big thanks to @madjar for his initial work!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7501
base-commit: 066d6146fc4d84848095b2633d4a82330c271121
