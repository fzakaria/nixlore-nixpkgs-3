From: "sufianrhazi" <sufianrhazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmux on build failure darwin
Date: Tue, 19 Jul 2016 02:09:56 +0000
Message-ID: <17092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17092
X-GitHub-Login: sufianrhazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Issue #16224 appears to have introduced a regression in darwin builds, this was detected by the automated build: https://hydra.nixos.org/build/36852692/log

Reverting commit 94627e658beabf2b4c766d31afa273a55879b46a causes a successful build.
### Steps to reproduce

On OS X (currently running OS X 10.11.5), run `nix-env -i tmux`

Output of the failed `nix-env -i tmux` can be found in this gist: https://gist.github.com/sufianrhazi/470f0854f6f23610e197485c50822338
## Technical details
- System: OS X 10.11.5
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre87025.cb53771

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17092
