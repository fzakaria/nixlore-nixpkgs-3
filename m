From: "justthinkering" <justthinkering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: solvespace: Opening a file dialog crashes Solvespace on KDE Plasma
Date: Wed, 06 Dec 2017 21:14:45 +0000
Message-ID: <32393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32393
X-GitHub-Login: justthinkering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using any of the following file menu commands opening a file dialog window will crash Solvespace on KDE Plasma:

 - Open...
 - Save
 - Save As...
 - Export Image...
 - Export 2d View...
 - Export 2d Section...
 - Export 3d Wireframe...
 - Export Triangle Mesh...
 - Export Surfaces...
 - Import...

If Solvespace is started from a konsole, one gets the following error message after the program crash:

```
(solvespace:5311): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
Trace/breakpoint trap
```

A similar, maybe the same, problem was already discussed in solvespace/solvespace#215, but could not be solved. In addition, other programs experience(d) similar problems in NixOS, e.g., #24943.

### Steps to reproduce

 - Install Solvespace by adding `solvespace` to the list of `environment.systemPackages` in `/etc/nixos/configuration.nix` and running `sudo nixos-rebuild switch`
 - Log in KDE Plasma
 - Open a Konsole
 - Run `solvespace`
 - Open a file dialog by, e.g., selecting File -> Save...

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.66, NixOS, 17.09.2281.b4a0c011e81 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2281.b4a0c011e81"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32393
