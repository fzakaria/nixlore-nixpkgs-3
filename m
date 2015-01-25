From: "malyn" <malyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rcm: Use Nix store path for RCM_LIB
Date: Sun, 25 Jan 2015 18:15:17 +0000
Message-ID: <5959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5959
X-GitHub-Login: malyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shell scripts in the rcm package use a relative path in order to
find the rcm.sh library.  That works fine when rcm is installed with
nix-env -- ~/.nix-profile/share/rcm exists as expected -- but does not
work when installed via /etc/nixos/configuration.nix.  In the
system-wide case, /run/current-system/sw/share does not contain the rcm
directory.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5959
base-commit: 61816b06e7f908c1f33c01312218e495f23426f1
