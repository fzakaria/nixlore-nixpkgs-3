From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] a2ps: fix build
Date: Wed, 12 Oct 2016 11:21:14 +0000
Message-ID: <19483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19483
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://hydra.nixos.org/build/41788034

https://hydra.nixos.org/build/41788034/nixlog/3

@fpletz there something really weird with this one. Like hydra, I had build breaks with the same error. However, the problem comes and goes and sometimes it built fine. Anyhow, hydra confirmed the build breaks without autoconf and my own runs show it also breaks without yacc (unfortunately considering you went through the trouble of patching both the .y and the .c with that last patch)...
###### Things done
- [x] Tested using sandboxing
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19483
base-commit: a0e791a14c924fa387e67f112becc7d09e26e187
