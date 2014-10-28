From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: Prevent issues like #4266
Date: Tue, 28 Oct 2014 22:17:28 +0000
Message-ID: <4709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4709
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes a full rebuild due to touching stdenv.

This should fix #4266 and would allow reverting the ugly hack #4273.

It also introduces `--reflink=auto` which greatly speeds up copying on filesystems that support reflinks.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4709
base-commit: 114a775254da06d9833deb1d513b47afe0684d73
