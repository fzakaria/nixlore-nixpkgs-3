From: "heca-project" <heca-project@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: callgrind_annotate doesn't work
Date: Wed, 01 Jan 2020 20:50:55 +0000
Message-ID: <76800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76800
X-GitHub-Login: heca-project
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`callgrind_annotate` doesn't work.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p valgrind --command callgrind_annotate`

**Expected behavior**
callgrind should work.

**Screenshots**

Instead I get `bash: /nix/store/7vwxxd11n9a86nxsc3mwly48whf8xdl0-valgrind-3.15.0/bin/callgrind_annotate: /usr/bin/perl: bad interpreter: No such file or directory`

**Additional context**

I noticed that `head /nix/store/7vwxxd11n9a86nxsc3mwly48whf8xdl0-valgrind-3.15.0/bin/callgrind_annotate` outputs

```
#! /usr/bin/perl -w
##--------------------------------------------------------------------##
##--- The cache simulation framework: instrumentation, recording   ---##
##--- and results printing.                                        ---##
##---                                           callgrind_annotate ---##
##--------------------------------------------------------------------##

#  This file is part of Callgrind, a cache-simulator and call graph
#  tracer built on Valgrind.
#
```

That `/usr/bin/perl` should be patched out.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.91, NixOS, 19.09.1693.eab4ee0c27c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1693.eab4ee0c27c, nixos-unstable-19.09pre189979.249b4ad9428, nixpkgs, nixpkgs-unstable, nixpos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76800
