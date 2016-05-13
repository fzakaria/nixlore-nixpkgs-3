From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rssh: init at 2.3.4
Date: Fri, 13 May 2016 08:31:53 +0000
Message-ID: <15427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15427
X-GitHub-Login: Shados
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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Some caveats and notes: 
- I have only tested this with rsync, scp, and sftp. cvs support should work, but rssh's chroot integration is unlikely to function without further work (which I'm not motivated to do, as it is not relevant for my use-case). 
- It is compiled without rdist support because rdist is ludicrously ancient (and not already packaged).
- Except one, the patches are from the AUR PKGBUILD for rssh, required as the upstream project is no longer actively maintained.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15427
base-commit: f7ec37f3e8d25ecb0d1d83f559db404aa0faf3e1
