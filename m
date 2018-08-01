From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Non-idempotent behaviour when overriding a package
Date: Wed, 01 Aug 2018 17:26:11 +0000
Message-ID: <44309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44309
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I overrode the teamviewer pkg (with the one from `master`), but the old teamviewer daemon was still running. After `nixos-rebuild switch`, I ran `teamviewer`, but it was trying to connect to a daemon which was running the old version of the package. As such the system configuration is not idempotent anymore. 

### Steps to reproduce
See description. 

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.55, NixOS, 18.03.git.a1299c9 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44309
