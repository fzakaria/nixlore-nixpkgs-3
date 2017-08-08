From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cc-wrapper: Fix standalone gcc
Date: Tue, 08 Aug 2017 00:42:28 +0000
Message-ID: <28021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28021
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This refactors changes to `add-flags.sh` introduced in #27672 to ensure that all salted variables are defined even if the wrapped program is invoked outside nix-build environment to address https://github.com/NixOS/nixpkgs/pull/27672#issuecomment-320763781 .

This pull request incorporates #28012 .

Currently I'm testing if this can build `kdeFrameworks.kidletime` on Linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28021
base-commit: 3e981b9e33141ec8bafd8ecf36cde9cbafaac180
