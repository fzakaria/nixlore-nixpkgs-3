From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Move all aliases into their own file.
Date: Fri, 18 Mar 2016 19:43:15 +0000
Message-ID: <14029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14029
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`

This patch just move a sub-part of all-packages into its own file.  I am separating this change from #14000, because it will bitrot quickly and force the rebase of the changes everytime.

This work is needed for making seamless security updates (#10851), as we would have to replace the `aliases` variable by another one taken from another tree.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14029
base-commit: 4d82228a63549c5896fe5e73b06178b37e349dde
