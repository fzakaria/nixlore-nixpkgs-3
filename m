From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] less: 481 -> 483
Date: Tue, 31 May 2016 16:52:01 +0000
Message-ID: <15868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15868
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The `less` update is extracted from #15856, and I took the liberty of adding a flag to support a personal peeve on the build level rather than exporting the wonderfully ironic `LESSSECURE` variable (see man page).

483 is not officially released by the looks of it (see http://greenwoodsoftware.com/less/), but is carried at least in Gentoo. The NEWS file reports:

```
    Major changes between "less" versions 481 and 483

    * Update Unicode database.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15868
base-commit: 8851cf304838d32d5eea08b63c896595cf4698a9
