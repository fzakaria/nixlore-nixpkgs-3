From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildLayeredImage can fail when other nix builds are in progress
Date: Wed, 18 Dec 2019 19:28:55 +0000
Message-ID: <75888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75888
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In [pkgs/build-support/docker/store-path-to-layer.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/docker/store-path-to-layer.sh), `tar` is run against `/nix/store`. But if you have multiple packages being built in parallel, and something is added to `/nix/store`, tar will fail with a `tar: /nix/store: file changed as we read it` message.

**To Reproduce**
Steps to reproduce the behavior:
Build a derivation that uses `buildLayeredImage` while at the same time building other derivations.

**Expected behavior**
No errors to occur.

**Additional context**
This is a similar problem to the one described #34137

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75888
