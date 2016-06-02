From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build NixOS from a Git submodule
Date: Thu, 02 Jun 2016 13:21:50 +0000
Message-ID: <15928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15928
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to 47950b53538471c1aff04b00790fadded7eca207, it is not possible to build NixOS if your Nixpkgs clone is a Git submodule, rather than a full Git repository. Attempting to do so fails with
```
error: Not a .git directory: /home/ttuegel/nixos-config/nixpkgs/.git
```
This directory does not exist in a submodule, but it can be accessed from the parent's `.git` under `.git/modules/<submodule>`.

/cc @obadz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15928
