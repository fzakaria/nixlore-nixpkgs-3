From: "sh01" <sh01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Ghostscript: Update URL and hash for ghostscript-9.18.tar.bz2 after upstream URL change
Date: Tue, 10 May 2016 00:11:21 +0000
Message-ID: <15342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15342
X-GitHub-Login: sh01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Upstream changed their package filing; in particular, http://downloads.ghostscript.com/public/ghostscript-9.18.tar.bz2 does not exist anymore, which breaks this build for me.

They have a replacement (hosted both on github and their own site in a different directory) but it hashes differently. I have not been able to find a copy of the file with the original hash, so I'm also changing the hash to match. I have spot a few copies on third-party mirrors, and they were consistent with the new version despite allegedly dating back to 2015.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15342
base-commit: ad0a9f5f52178a4b8b69e231c839b3fabfee3b2d
