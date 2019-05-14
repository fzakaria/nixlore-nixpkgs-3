From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser's Qt version is out of sync
Date: Tue, 14 May 2019 13:39:55 +0000
Message-ID: <61492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61492
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ qutebrowser 
16:38:24 WARNING: Combining PyQt 5.11.3 with Qt 5.12.0 is unsupported! Ensure all versions are newer than 5.12 to avoid potential issues.
16:38:24 WARNING: Could not find the Qt platform plugin "xcb" in ""
16:38:24 CRITICAL: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Fatal Python error: Aborted

Current thread 0x00007fae88e6ec00 (most recent call first):
  File "/nix/store/xi3v8sgv3lngqhfqbrbrsf11y54hgvq2-qutebrowser-1.6.2/lib/python3.7/site-packages/qutebrowser/app.py", line 805 in __init__
  File "/nix/store/xi3v8sgv3lngqhfqbrbrsf11y54hgvq2-qutebrowser-1.6.2/lib/python3.7/site-packages/qutebrowser/app.py", line 105 in run
  File "/nix/store/xi3v8sgv3lngqhfqbrbrsf11y54hgvq2-qutebrowser-1.6.2/lib/python3.7/site-packages/qutebrowser/qutebrowser.py", line 194 in main
  File "/nix/store/xi3v8sgv3lngqhfqbrbrsf11y54hgvq2-qutebrowser-1.6.2/bin/..qutebrowser-wrapped-wrapped", line 11 in <module>
Aborted (core dumped)
```
### Steps to reproduce
```
nix-shell -p qutebrowser --command qutebrowser
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.42, NixOS, 19.03.172581.727e5bce880 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(elmo): `"nixpkgs-19.03.172604.7cd2e4ebe8c"`
 - channels(root): `"nixos-19.03.172581.727e5bce880"`
 - nixpkgs: `/home/elmo/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61492
