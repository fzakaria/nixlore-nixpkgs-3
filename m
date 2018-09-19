From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yabar: test and module are broken
Date: Wed, 19 Sep 2018 15:53:40 +0000
Message-ID: <46899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46899
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos/tests/yabar` fails intermittently on hydra: https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.yabar.x86_64-linux/all .  Affects master and 18.09, cc #45960. 

From the logs, it looks like the `yabar` service exits because no bar is defined. But due to incorrect timing the test _accidentally_ :smile:  succeeds sometimes because the test vm shuts down before the `yabar` service exits.

A quick look into the `yabar` module also lets me suspect that the config files it generates are syntactically incorrect (semicolons which shouldn't be there according to upstream doc), but I didn't have time to investigate further.

cc maintainer @Ma27  - if you don't have time to fix it we should at least remove the yabar test from `release.nix` to disable it on Hydra, it's not helpful in the current state.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46899
