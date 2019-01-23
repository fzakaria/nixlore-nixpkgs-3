From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get rid of "infixSalt" hacks, use proper roles
Date: Wed, 23 Jan 2019 15:58:22 +0000
Message-ID: <54502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54502
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

infixSalt is used in bintools-wrapper & cc-wrapper to separate flags for the build / host / target. The issue is that it messes up doing native cross compilation. We will have the same system triple for all three of (build, host, target) but we still want to separate these based on their role.

For instance, consider static packages, we don't want to pull in flags meant for static packages when building for non-static packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54502
