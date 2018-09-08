From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [18.09] set min version back to 1.11
Date: Sat, 08 Sep 2018 22:11:51 +0000
Message-ID: <46401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46401
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This reverts the minver.nix change as well as commits that introduced 2.0 language features. Need more feedback on whether this is okay. My impression was that this was the original intention, to make things easier on users. As a rule, we should make sure it is always be possible to upgrade yearly, so 17.03 -> 18.03 should work and 17.09 -> 18.09 should also work. Eventually we may want to make one of the biyearly releases a LTS.

Fixes #46387

*Note*: this just effects the release-18.09 branch. The minver is still 2.0 in master.

For reference, if you ever need to check for nix 1.0 support, just do ```nix-shell -p nix1 --run 'nix-env -qaP	-f.'```.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46401
base-commit: 01f75ae0fd472b4356c8935fa8c1ad9231f628a7
