From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CUPS Printers not found in GTK applications
Date: Thu, 26 Sep 2019 17:20:59 +0000
Message-ID: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Printers which are configured and working in CUPS do not show up in the print dialog of GTK applications. Previously there was a Print to file (PDF) printer option which is no longer present. Notably Firefox and Evince are effected.

I am using Sway as my window manager which may be relevant, but printing worked previously.

I tested with Okular a QT application and it does still have all the printers available to it including print to file.

**To Reproduce**
Steps to reproduce the behavior:
1. Enable printing as configure a printer with CUPS
2. Open a GTK application and attempt to print a document
3. Notice the print dialog has no options to print

**Expected behavior**
See configured printers in the print dialog as well as the Print to File (PDF) option.

**Additional context**
Relevant sections of `/etc/nixos/configuration.nix:
```nix
  # Enable CUPS to print documents.
  services.printing = {
    enable = true;
    defaultShared = true;
  };
  services.avahi.enable = true;
  services.avahi.nssmdns = true;
  programs.system-config-printer.enable = true;
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.16, NixOS, 20.03pre193829.f0fec244ca3 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-20.03pre193829.f0fec244ca3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69559
