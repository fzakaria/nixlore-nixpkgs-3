From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Replace references to all-packages.nix, by references to the top-level
Date: Sun, 13 Mar 2016 18:39:47 +0000
Message-ID: <13896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13896
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is extracted from the larger pull request #10851 , and was requested as a cleaner approach than was was done in #10307.

This change is useful, as we now have only a single point of entry in `all-packages.nix`, which is the top-level `default.nix` file of nixpkgs.

Having this change, will allow to split `all-packages.nix` file into one which contains the logic, and another one which contains the list of packages.  Thus giving us the ability to re-indent this one correctly.

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13896
base-commit: 94774a717bf8600450b7a9a36d89f5605bacfec4
