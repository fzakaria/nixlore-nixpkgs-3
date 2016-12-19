From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Parted 3.2 not building on Hydra anymore
Date: Mon, 19 Dec 2016 12:07:49 +0000
Message-ID: <21281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21281
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Parted fails to run some of the device-mapper tests. Until now, they have always been skipped due to not running as they were not run with uid 0. Unstable Nix seems to use user namespaces with uid 0.

See the log here: http://hydra.nixos.org/build/45093914/nixlog/1
It's causing multiple builds like this to fail: http://hydra.nixos.org/build/45093914

Similar issue: #21145

### Steps to reproduce

Build parted with unstable nix, using the user namespaces rather than the traditional chroot.

## Technical details

hydra.nixos.org

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21281
