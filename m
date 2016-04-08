From: "micxjo" <micxjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] optipng: 0.7.5 -> 0.7.6 (CVE-2016-2191)
Date: Fri, 08 Apr 2016 07:01:54 +0000
Message-ID: <14529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14529
X-GitHub-Login: micxjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

0.7.6 contains a fix for CVE-2016-2191:

> An invalid write may occur in optipng before version 0.7.6 while
> processing bitmap images due to `crt_row' being (inc|dec)remented
> without any boundary checking when encountering delta escapes. This
> issue can possibly be used to execute arbitrary code.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14529
base-commit: ab58c22d6ad6c8c26c5c8b65e4f7be73158208e6
