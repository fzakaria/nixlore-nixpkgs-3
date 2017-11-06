From: "cbarrett" <cbarrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cleanup: shell initialization
Date: Mon, 06 Nov 2017 15:05:30 +0000
Message-ID: <31322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31322
X-GitHub-Login: cbarrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #30284 I noted that we have three separate variables to track if either fish, bash or zsh init files had been sourced.

Braindump: It seems like it would be smart to not only have a single variable that tracks if nix-related initialization has been run, but also to do this initialization in a single file. We could write this config into a single file for POSIX-compataible shells, and use fenv or a fenv-like wrapper for non-POSIX shells. For any per-shell customization needed the file would check $SHELL and execute the appropriate initialization code. This file could even potentially be assembled dynamically on nixos/nix-darwin at least.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31322
