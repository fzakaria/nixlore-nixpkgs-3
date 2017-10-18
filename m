From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser doesn't start (incompatible Qt version)
Date: Wed, 18 Oct 2017 14:49:38 +0000
Message-ID: <30540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30540
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

qutebrowser doesn't start because of the following error:

    16:45:13 CRITICAL: Cannot mix incompatible Qt library (version 0x50901) with this library (version 0x50902)
    Fatal Python error: Aborted

    Current thread 0x00007fd912c5a580 (most recent call first):
      File "/nix/store/87dk7zl5cam1rz0j1912188vf9drmadi-qutebrowser-1.0.2/lib/python3.6/site-
    packages/qutebrowser/misc/sql.py", line 95 in init
      File "/nix/store/87dk7zl5cam1rz0j1912188vf9drmadi-qutebrowser-1.0.2/lib/python3.6/site-
    packages/qutebrowser/app.py", line 444 in _init_modules
      File "/nix/store/87dk7zl5cam1rz0j1912188vf9drmadi-qutebrowser-1.0.2/lib/python3.6/site-
    packages/qutebrowser/app.py", line 163 in init
      File "/nix/store/87dk7zl5cam1rz0j1912188vf9drmadi-qutebrowser-1.0.2/lib/python3.6/site-
    packages/qutebrowser/app.py", line 137 in run
      File "/nix/store/87dk7zl5cam1rz0j1912188vf9drmadi-qutebrowser-1.0.2/lib/python3.6/site-
    packages/qutebrowser/qutebrowser.py", line 186 in main
      File "/nix/store/87dk7zl5cam1rz0j1912188vf9drmadi-qutebrowser-1.0.2/bin/..qutebrowser-wrapped-wrapped", line 12 in <module>
    fish: “qutebrowser” terminated by signal SIGABRT (Abort)

### Steps to reproduce

Just install qutebrowser.

## Technical details

* System: 18.03pre118082.00e56fbbee (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "18.03pre118082.00e56fbbee"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30540
