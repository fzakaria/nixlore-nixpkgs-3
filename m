From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] slic3r: Add LWP for "Send to printer"
Date: Mon, 18 Jul 2016 19:03:04 +0000
Message-ID: <17072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17072
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The current slic3r package does not have a dependency on the LWP module.
###### Things done

This patch adds a dependency on the LWP perl module so that Slic3r can
make HTTP connections to Octoprint and send G-code to a remote printer.
- [X] Tested using sandboxing
  - Built on platform(s)
    - [X] NixOS
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md]

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17072
base-commit: a7202bf47d56861b43af1e174b68da3178ce9215
