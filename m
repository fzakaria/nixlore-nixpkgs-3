From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Compile kernel modules with the same hardening settings as the kernel
Date: Tue, 26 Jun 2018 10:18:26 +0000
Message-ID: <42607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42607
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/issues/39225 we saw a hard-to-trace ABI breakage between the kernel and an out-of-tree kernel module. The root cause was different hardeningDisable settings for the kernel and the out-of-tree module. I see no good reason for those hardening settings to be different.

Other out-of-tree kernel modules also have wildly different hardening settings:
```
grep -r hardeningDisable /nix/nixpkgs/pkgs/os-specific-linux | handpicked-selection
./acpi-call/default.nix:  hardeningDisable = [ "pic" ];
./ati-drivers/default.nix:  hardeningDisable = [ "pic" "format" ];
./beegfs/kernel-module.nix:  hardeningDisable = [ "fortify" "pic" "stackprotector" ];
```                                                                         
I don't want to see another weird ABI breaking in the future.

We should unify all those hardening settings by inheriting from the kernel's hardening settings. We already do inherit stdenv from the kernel compilation run for module compilation, so the approach could be similar.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42607
