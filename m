From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix broken "khard"
Date: Fri, 19 Feb 2016 15:11:49 +0000
Message-ID: <13128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13128
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This reverts commit 51e0077e79975649df8c0127a39065cf001c599e.~~

---

~~This revert is done due to a runtime error. `khard` does not find the `yaml` module anymore, though dependency have not changed as far as I can see and the `pyyaml` module is in the dependencies.~~

~~Reverting to previous version (I don't know why there was a version hop between 0.6.\* and 0.8.*) until I can find the issue.~~

---

Fixed import failure by re-writing dependencies and adding missing one.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13128
base-commit: 360b5ab9b6ef8fd5e61b5362c9c8ad8d1a7fd976
