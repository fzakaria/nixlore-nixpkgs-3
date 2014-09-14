From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cargoSnapshot: Add package
Date: Sun, 14 Sep 2014 02:58:56 +0000
Message-ID: <4074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4074
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo downloads your Rust project's dependencies and builds your
project.

Note that the 'cargo' derivation is actually broken because we don't
have support for automatically generating Rust dependencies yet
(and manually specifying and updating them would probably be too time
consuming).

However, I've still added it to avoid duplication of work in case someone wants
to finish it.

In the mean time, we can use the cargoSnapshot derivation instead, which simply
uses a binary build.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4074
base-commit: 259bbdd5e428f61a627e41736831107270d1b38c
