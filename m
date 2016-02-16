From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pijul: 0.2-6ab9ba
Date: Tue, 16 Feb 2016 11:02:45 +0000
Message-ID: <13027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13027
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pijul 0.1 broke due to the repo disappearing and reappearing for a rewrite in Rust.

See #12924 for details. 6ab9ba was given by the Pijul maintainer to use.

This was not a straightforward upgrade. I had to fix `buildRustPackage` not working with a nested `sourceRoot`. Sadly I think this is going to cause a rebuild for all the Rust things!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13027
base-commit: 7fcce2a9f09f45de51be85da7c62b109af95d753
