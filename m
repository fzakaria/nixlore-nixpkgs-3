From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hardened VirtualBox is broken
Date: Fri, 31 Mar 2017 19:59:48 +0000
Message-ID: <24512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24512
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

1) We need to wrap Qt 5 applications for them to work correctly (for example to have working file dialogs when GTK3 integration is used) -- so we wrap VirtualBox;
2) Wrappers are currently implemented as shell scripts (see https://github.com/NixOS/nixpkgs/issues/11133);
3) Hardened VirtualBox requires its binaries to be suid -- we achieve this using our setuid wrappers.

We need to save all uids in our wrapper intact and Linux doesn't allow us to run shell scripts that way. So we can't currently fully use hardened VirtualBox (especially in GTK environments, but other bugs may surface).

### Steps to reproduce

1) Install and run hardened VirtualBox;
2) Attempt to open a file in a GTK environment.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) 186cc512a68e228d8768f4c817f072b112b922d3

A proper way out of this is to fix #11133 however we also need to somehow fix this on release channel without introducing such groundbreaking changes. I propose to disable hardening in VirtualBox on 17.03 unless anyone has a better idea.

EDIT: clarified that VirtualBox _works_ somewhat, but not ideally.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24512
