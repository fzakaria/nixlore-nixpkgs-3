From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GRUB 2: Gnome_Dark.png missing
Date: Wed, 14 Jun 2017 07:31:56 +0000
Message-ID: <26565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26565
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

(my branch was rebased to upstream just now to commit https://github.com/NixOS/nixpkgs/commit/cc0ce6b7a61976c9ea517d12daf62505365c0b8a)

```
[root@nixos:~/nixpkgs]# nixos-rebuild switch -I ~
building Nix...
building the system configuration...
updating GRUB 2 menu...
cannot copy /nix/store/sj1psbij342r12xv61fx6jcxwapkkj3g-gnome-dark-2015-02-27/share/artwork/gnome/Gnome_Dark.png to /boot
warning: error(s) occurred while switching to the new configuration

[root@nixos:~/nixpkgs]# ls /nix/store/sj1psbij342r12xv61fx6jcxwapkkj3g-gnome-dark-2015-02-27/share/artwork/gnome/Gnome_Dark.png
ls: cannot access '/nix/store/sj1psbij342r12xv61fx6jcxwapkkj3g-gnome-dark-2015-02-27/share/artwork/gnome/Gnome_Dark.png': No such file or directory
```

@romildo maybe related to https://github.com/NixOS/nixpkgs/pull/26460?

### Steps to reproduce

basic NixOS VM should be sufficient

## Technical details

* System: NixOS 17.09.git.250ec90 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.03.1123.4a7a03913d"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26565
