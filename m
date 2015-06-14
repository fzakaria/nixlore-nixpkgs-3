From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] findutils: disable test_canonicalize as it fails when user doesn't have permission to list all TMPDIR's parent directories
Date: Sun, 14 Jun 2015 11:30:34 +0000
Message-ID: <8324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8324
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's probably a better way of doing this (e.g. detecting the situation and selectively skipping the test), and it's probably something that should be fixed upstream.

But... this works for now. Without this patch it precludes users from using a `TMPDIR` in their home directory. Which might be necessary if your `/tmp` is mounted `noexec`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8324
base-commit: a2deb7a2c95c5ba7365ac028e13e67dd17d6c602
