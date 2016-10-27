From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ipfs: i20160112 -> 0.4.4, fetchgx
Date: Thu, 27 Oct 2016 17:11:18 +0000
Message-ID: <19931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19931
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)

_BUT_
-> the build process fails with

```
ERROR: [33 / 33 ] parallel fetch: failed to fetch package: [..] dial tcp: lookup ipfs.io on [::1]:53: read udp [::1]:33704->[::1]:53: read: connection refused
```

So it seems that DNS requests by `gx` do not work inside the sandbox. Does somebody have an idea why and how to fix that?
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

- switched from rev to official release
- added preBuild to install gx dependencies
- removed broken flag

Signed-off-by: Maximilian Güntner code@klandest.in

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19931
base-commit: 334d8705d5481ad8e9cc70fbb2d3372bbc4b9de0
