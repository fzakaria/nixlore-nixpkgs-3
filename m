From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (all?) rust projects need hashes updated, broken by recent change
Date: Tue, 09 Jan 2018 12:33:22 +0000
Message-ID: <33647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33647
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://github.com/NixOS/nixpkgs/commit/0af2c5891bfccfe5a6e8ba67e95c5852c45529d2

Breaks all rust projects I use, likely all in (and out) of the nixpkgs tree. `grep`ing for "cargoSha256" shows there are 49 instances in-tree, most of which were not updated with the change.

### Steps to reproduce

* Try to build any rust project in tree (`ripgrep`, `fd`, etc)
* Error due to wrong hash
* Discover someone pushed blatant breakage to master and be sad

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33647
