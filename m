From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: give melpa and melpa-stable own scope
Date: Mon, 05 Mar 2018 15:26:03 +0000
Message-ID: <36345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36345
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Melpa and Melpa Stable interfere with each other. Before this, Melpa
unstable will pull in dependencies from MelpaStable (even when Melpa
has the dependency). This moves melpa unstable and stable into their
own scopes to keep them separate.

Shouldn't break anything, but interested in feedback if it does.

/cc @mdorman @ttuegel @oxij 

Also fixes ttuegel/emacs2nix#43 and part of #11503.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36345
base-commit: 830ccafedc6d3b0d51429b0c68c8b76ff9cadff4
