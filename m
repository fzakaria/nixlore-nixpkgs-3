From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rpm: fix build error with chroot
Date: Wed, 04 May 2016 09:49:43 +0000
Message-ID: <15212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15212
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

If `nix.useChroot` is `true`, I get the following error:

```
DESTDIR="" pkglibdir="/nix/store/21ikz5fvnsj89r2lpbqs3k49falds004-rpm-4.12.0/lib/rpm" \
        /nix/store/d20f169ryps7ds2qak0r5n1f4hhxr80h-bash-4.3-p42/bin/bash ./installplatform \
                rpmrc platform macros \
                unknown linux -gnu
/nix/store/7b38vz4w4rjwwww3k53h4s4ysf1ff4gx-coreutils-8.25/bin/mkdir: cannot create directory '/var': Permission denied
Makefile:1808: recipe for target 'install-data-local' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15212
base-commit: 007ea84222f31ee96202ad96d68446ce2795e387
