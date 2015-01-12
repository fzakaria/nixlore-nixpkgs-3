From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coan: don't double-gzip man page
Date: Mon, 12 Jan 2015 03:54:32 +0000
Message-ID: <5722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5722
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`make install` gzips `coan.1` with the wrong extension (`.1`).
So Nix re-compresses it.
Result: `coan.1.1.gz`, and a screen full of gobbledygook.

(But not while testing, of course... :unamused: )

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5722
base-commit: 757071af5bd1bf2563748be38f6248d0effa5fcc
