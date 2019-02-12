From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zoneminder: fix build issue when using createLocally database
Date: Tue, 12 Feb 2019 21:50:32 +0000
Message-ID: <55667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55667
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
In its current state, a configuration.nix enabling the zoneminder service and setting its 'database.createLocally" flag cannot be build.
It is caused by providing wrongly typed arguments to the ensureUsers and ensurePermissions built-ins.

###### Things done
Fix the types: 
  - list for ensureUsers
  - set for ensurePermissions

Note that the createLocally logic is still broken for user permission reason. I'll look into it in a following PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55667
base-commit: eac2aaf85fc81c28160a90383e11fa49575d77aa
