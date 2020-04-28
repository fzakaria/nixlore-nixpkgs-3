From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Podman packaging impurities
Date: Tue, 28 Apr 2020 19:24:27 +0000
Message-ID: <86245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86245
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Podman's packaging isn't following the spirit of Nix, as far as I can tell. It seems to pull in a bunch of run-time executable dependencies via PATH resolution instead of build-time resolution.

**To Reproduce**
nix-shell -p podman --run podman

```
$ nix-shell -p podman --run podman
ERRO[0000] cannot find mappings for user grahamc: No subuid ranges found for user "grahamc" in /etc/subuid
Error: could not get runtime: could not find a working conmon binary (configured options: [/usr/libexec/podman/conmon /usr/local/libexec/podman/conmon /usr/local/lib/podman/conmon /usr/bin/conmon /usr/sbin/conmon /usr/local/bin/conmon /usr/local/sbin/conmon /run/current-system/sw/bin/conmon]): invalid argument
```

based on the module, it looks like several run-time executables are referenced through PATH resolution instead of build-time pinning: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/podman.nix#L80-L89

**Expected behavior**
Nix's  build products should have stable references to their run-time dependencies whenever possible. Given podman's rootless container support, I doubly expected `nix-shell -p podman` to give a usable podman.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86245
