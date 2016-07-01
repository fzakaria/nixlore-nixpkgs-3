From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/update-users-groups.pl: print UIDs and GIDs
Date: Fri, 01 Jul 2016 11:20:48 +0000
Message-ID: <16640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16640
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This makes it possible for users to take action and fixup the UIDs/GIDs
that NixOS won't touch.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Instead of showing this output from "nixos-rebuild switch":

```
  warning: not applying GID change of group ‘munin’
  warning: not applying UID change of user ‘ntp’
```

print this:

```
  warning: not applying GID change of group ‘munin’ (95 -> 102)
  warning: not applying UID change of user ‘ntp’ (3 -> 179)
```

This makes it possible for users to take action and fixup the UIDs/GIDs
that NixOS won't touch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16640
base-commit: b5e237bda66095eaa3c071ba58b1282ea4a45651
