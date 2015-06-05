From: "unjordy" <unjordy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustPackage fetch-builder.sh fails if package doesn't contain Cargo.lock
Date: Fri, 05 Jun 2015 09:24:43 +0000
Message-ID: <8186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8186
X-GitHub-Login: unjordy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The buildRustPackage builder script fetch-builder.sh fails with `rm: cannot remove 'Cargo.lock': No such file or directory` if the package it's building doesn't include a Cargo.lock file. According to the Cargo documentation, this file is usually included in source trees for executables, but not for libraries. It looks like right now we depend on rewriting the Cargo.lock file for deterministic builds. As a workaround when Cargo.lock is absent, would it make sense to have the builder run `cargo update` against the local rustRegistry and use the generated Cargo.lock file in the build?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8186
