From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gitea: Nix store paths are permanantly associated with repos + ssh keys
Date: Mon, 04 Jun 2018 00:47:23 +0000
Message-ID: <41436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41436
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When repos are created on a gitea server running on nixos, various git hooks under the repository link directly to the nix path of the gitea binary. Likewise, adding ssh keys adds them specifically for the nix path of the currently running gitea binary.

When a new version of gitea is installed, and the old one garbage collected, this results in a) hooks producing errors, and b) ssh accesses failing.

Due to their common history, this likely affects gogs too.

### Steps to reproduce

* Enable gitea
* Create a repository
* Update gitea
* GC old gitea
* Try to pull/push/etc the old repository

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41436
