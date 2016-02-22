From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kippo: revert twisted dependency
Date: Mon, 22 Feb 2016 19:03:44 +0000
Message-ID: <13373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13373
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested via `nix.useChroot`.
- [x] Built on platform(s): NixOS
- [x] Tested compilation of all pkgs that depend on this change.
- [x] Tested execution of binary products.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### Extra

Fixes: https://github.com/desaster/kippo/issues/192
IPluggableAuthenticationModules has been removed from the latest Twisted. Upstream is aware of the issue and has recommended using an earlier version of Twisted. This patch reverts the twisted dependency to twisted_11. I presume that version exists due to other similar issues with the library.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13373
base-commit: 2919200db320b8d34f074bf5426e4cddddc515a5
