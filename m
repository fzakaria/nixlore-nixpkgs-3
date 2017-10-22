From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: torcs : geometry.cpp:373:15: error: 'isnan' was not declared in this scope
Date: Sun, 22 Oct 2017 09:44:09 +0000
Message-ID: <30680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30680
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`torcs` failed to build with `geometry.cpp:373:15: error: 'isnan' was not declared in this scope` 

Full building log [torcs_log.txt](https://github.com/NixOS/nixpkgs/files/1404764/torcs_log.txt)

[patch](https://sourceforge.net/p/torcs/support-requests/11/) exists but I am not sure how to apply it correctly. Could be easy for anyone who know the process.

### Steps to reproduce
    $ cd /nix/nixpkgs/; git rev-parse HEAD
    6d86fcb86de75a307684cf2e6b8a518bd458427c

    $ nix-shell -I nixpkgs=/nix/nixpkgs -p torcs 2>&1 | tee torcs_log.txt

## Technical details

 * System: NixOS: 18.03.git.00e56fb (Impala)
 * Nix version: nix-env (Nix) 1.11.15
 * Nixpkgs version: "18.03pre117327.3fe7cddc30"
 * Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30680
