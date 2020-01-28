From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulkan has stopped working altogether (amdgpu?)
Date: Tue, 28 Jan 2020 04:45:02 +0000
Message-ID: <78657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78657
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any Vulkan application attempting to launch crashes immediately, including `vulkaninfo`.

**To Reproduce**
1. Install `vulkan-tools`
2. Execute `vulkaninfo`
3. Receive the following message
```
==========
VULKANINFO
==========

Vulkan Instance Version: 1.1.114

ac_rtld error: !ehdr
ELF error: Request error: not an ELF file
fish: “vulkaninfo” terminated by signal SIGSEGV (Address boundary error)
```
This happens for native programs and non-native programs.

**Additional context**
I'm using the amdgpu driver on a Radeon R9 380. Everything used to work fine before updating today (but I hadn't updated in almost a month, mind you).

Given I can freely switch between the good and bad configurations on runtime, I guess this has nothing to do with the kernel itself.

**Metadata**
Current (malfunctioning) version:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.15, NixOS, 20.03pre210639.e59dcf8ccec (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre210639.e59dcf8ccec"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Last known good version:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.6, NixOS, 20.03pre206438.a06925d8c60 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre210639.e59dcf8ccec"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78657
