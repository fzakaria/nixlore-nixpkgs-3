From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cpio: patch CVE-2016-2037, out of bounds write
Date: Fri, 26 Feb 2016 15:53:56 +0000
Message-ID: <13489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13489
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, it is a 1-byte out of bounds write, so pretty small. Causes an application crash. Not sure if it has far reaching consequences beyond that.

Working on ticking these off:
###### Things done:
- [x] Tested via `nix.useChroot`.
- [x] Built on platform(s): linux x86 64.
- [ ] Tested compilation of all pkgs that depend on this change.
- [ ] Tested execution of binary products.
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13489
base-commit: 32e954db64c0c0118fbc1c542374a20ba57fccca
