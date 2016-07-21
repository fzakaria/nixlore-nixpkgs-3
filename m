From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] syncthing: Allow the user service to be enabled with systemctl
Date: Thu, 21 Jul 2016 01:18:18 +0000
Message-ID: <17136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17136
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently the user service unit has no `wantedB`: it can't be set to auto-start with `systemctl --user enable syncthing`. This change sets the unit to the `default.target`, also adding a network dependency.
###### Things done
- [x] Tested using sandboxing
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17136
base-commit: c4c75514a2ab60b4fdfd1fe3842f8bd00b8b7490
