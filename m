From: "parisni" <parisni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser on ubuntu core dump
Date: Sat, 17 Aug 2019 13:14:28 +0000
Message-ID: <66755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66755
X-GitHub-Login: parisni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I am using nix on ubuntu 18.04. I tried to install `qutebrozser`. I get this error:
```
15:07:22 WARNING: qglx_findConfig: Failed to finding matching FBConfig (8 8 8 0)
15:07:22 WARNING: qglx_findConfig: Failed to finding matching FBConfig (1 8 8 0)
15:07:22 WARNING: qglx_findConfig: Failed to finding matching FBConfig (1 1 8 0)
15:07:22 WARNING: qglx_findConfig: Failed to finding matching FBConfig (1 1 1 0)
15:07:22 WARNING: qglx_findConfig: Failed to finding matching FBConfig (1 1 1 0)
15:07:22 WARNING: qglx_findConfig: Failed to finding matching FBConfig (8 8 8 0)
15:07:22 WARNING: qglx_findConfig: Failed to finding matching FBConfig (1 8 8 0)
15:07:22 WARNING: qglx_findConfig: Failed to finding matching FBConfig (1 1 8 0)
15:07:22 WARNING: qglx_findConfig: Failed to finding matching FBConfig (1 1 1 0)
15:07:22 WARNING: qglx_findConfig: Failed to finding matching FBConfig (1 1 1 0)
15:07:22 CRITICAL: Could not initialize GLX
Fatal Python error: Aborted

Current thread 0x00007fcd8aa56b80 (most recent call first):
  File "/nix/store/wixi6m358qircrsabvm7v3ypbblfwhbw-qutebrowser-1.7.0/lib/python3.7/site-packages/qutebrowser/app.py", line 814 in __init__
  File "/nix/store/wixi6m358qircrsabvm7v3ypbblfwhbw-qutebrowser-1.7.0/lib/python3.7/site-packages/qutebrowser/app.py", line 105 in run
  File "/nix/store/wixi6m358qircrsabvm7v3ypbblfwhbw-qutebrowser-1.7.0/lib/python3.7/site-packages/qutebrowser/qutebrowser.py", line 199 in main
  File "/nix/store/wixi6m358qircrsabvm7v3ypbblfwhbw-qutebrowser-1.7.0/bin/.qutebrowser-wrapped", line 11 in <module>
Aborted (core dumped)
```
**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -id qutebrowser

**metadata**
```
- system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-58-generic, Ubuntu, 18.04.3 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(nparis): `"nixpkgs-19.09pre188239.c0e56afddbc"`
 - nixpkgs: `/home/parisni/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66755
