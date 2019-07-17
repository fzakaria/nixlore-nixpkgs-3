From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser: This application failed to start because no Qt platform plugin could be initialized.
Date: Wed, 17 Jul 2019 10:09:13 +0000
Message-ID: <64984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64984
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`qutebrowser` aborts and produces the following error:
```
16:55:22 WARNING: Could not find the Qt platform plugin "xcb" in ""
16:55:22 CRITICAL: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Fatal Python error: Aborted

Current thread 0x00007ff93979eb80 (most recent call first):
  File "/nix/store/i34zmpg99l9b21qjg78alqj8vzh7q6zl-qutebrowser-1.6.3/lib/python3.7/site-packages/qutebrowser/misc/earlyinit.py", line 87 in _die
  File "/nix/store/i34zmpg99l9b21qjg78alqj8vzh7q6zl-qutebrowser-1.6.3/lib/python3.7/site-packages/qutebrowser/misc/earlyinit.py", line 222 in _check_modules
  File "/nix/store/i34zmpg99l9b21qjg78alqj8vzh7q6zl-qutebrowser-1.6.3/lib/python3.7/site-packages/qutebrowser/misc/earlyinit.py", line 238 in check_libraries
  File "/nix/store/i34zmpg99l9b21qjg78alqj8vzh7q6zl-qutebrowser-1.6.3/lib/python3.7/site-packages/qutebrowser/misc/earlyinit.py", line 296 in early_init
  File "/nix/store/i34zmpg99l9b21qjg78alqj8vzh7q6zl-qutebrowser-1.6.3/lib/python3.7/site-packages/qutebrowser/qutebrowser.py", line 190 in main
  File "/nix/store/i34zmpg99l9b21qjg78alqj8vzh7q6zl-qutebrowser-1.6.3/bin/..qutebrowser-wrapped-wrapped", line 11 in <module>
```
I suspect it's due to #54525, but when I started building a NixOS vm with the merge commit checked out, Nix started building `cmake`; I just don't have the computing resources to build from such a starting point.

What I do know is that the problem exists in ef6f912245b but not in 696767a9c9dc

### Steps to reproduce

1. Run `qutebrowser`

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.58, NixOS, 19.09.git.ef6f912245b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre172038.5d3fd3674a6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64984
