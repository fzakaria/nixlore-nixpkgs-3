From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ati-drivers: Backport of fglrx fixes from testing
Date: Sat, 16 Jan 2016 10:14:08 +0000
Message-ID: <12418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12418
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Removed a collision in the nix store
- Removed dependency on qt
- Fixed opengl and direct rendering by correcting some link paths
- fglrx_gpl_symbol.patch supresses a warning about module fglrx taint
- Some code refactored in builder.sh
- Comments added/modified

This pull request fixes https://github.com/NixOS/nixpkgs/issues/11740 and I recommend that it be considered as a hotfix for the stable channel due to the fact that opengl and direct rendering are broken there too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12418
base-commit: 4a860b8fbfb264d5a754f59113b23e4093a51b7a
