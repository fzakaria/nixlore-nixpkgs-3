From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/release-combined.nix: make test set consistent with release-small.nix
Date: Mon, 07 May 2018 16:47:21 +0000
Message-ID: <40131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40131
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Tests for the "small" NixOS channel should be a subset of tests for the full "release" channel so these channels advance consistently. Currently, the small channel can be blocked while the full channel advances, which does not make much sense.

Fix this by adding some tests to `release-combined.nix` that previously were only in `release-small.nix`.

(Eventually the common "small" subset of tests should be factored out to force consistency but I'll save that for another time.)

cc @srhb @vcunat 

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40131
base-commit: 7499e4a5b917227696b7292ae1bd728d6b1978b0
