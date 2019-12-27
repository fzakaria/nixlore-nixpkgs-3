From: "snglth" <snglth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flacon fails to run under Wayland session
Date: Fri, 27 Dec 2019 21:42:29 +0000
Message-ID: <76588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76588
X-GitHub-Login: snglth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Flacon fails to start under wayland (sway) session with following message:
```
qt.qpa.plugin: Could not find the Qt platform plugin "wayland-egl" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```
**To Reproduce**
Steps to reproduce the behavior:
1. Run flacon under sway session
2. See it fails

**Expected behavior**
It should work like virtually any Qt5 application


**Metadata**
```
> nix run nixpkgs.nix-info -c nix-info -m                                                                                                                                                                                                                                                           ~/.config/nixpkgs/overlays
[1 copied, 0.0 MiB DL]
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.90, NixOS, 19.09.1654.dd26550fda5 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(ilsh): `"home-manager-19.09, nixpkgs-20.03pre206486.a8fc904c7c0"`
 - nixpkgs: `/home/ilsh/.nix-defexpr/channels/nixpkgs
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: flacon
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76588
