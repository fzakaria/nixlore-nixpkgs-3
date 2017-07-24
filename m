From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv/setup.sh: undo `local -n` change
Date: Mon, 24 Jul 2017 17:20:26 +0000
Message-ID: <27618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27618
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`local -n` is theoretically better than the eval solution this is adding back, but until we can rely on a particular version of bash in nix-shell, this just breaks too much stuff.

See https://github.com/NixOS/nix/commit/c94f3d5575d7af5403274d1e9e2f3c9d72989751 and https://github.com/NixOS/nix/pull/1483 for the better long-term solution.

###### Motivation for this change

macOS and CentOS (among probably others) have `nix-shell` broken by default right now. Until `nixpkgs-unstable` gets rid of `local -n`, this will cause (and is causing) a ton of pain. I'm doing this directly against master because I want to get a successful Hydra build to bump `nixpkgs-unstable` back to a good state ASAP.

We'll also need to do this to other `local -n` instances on staging

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27618
base-commit: 1dd6e7dcbc4ea5ac71815e95b050b45c046d7745
