From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.crashDump.enable = true; broken
Date: Tue, 29 Nov 2016 16:50:24 +0000
Message-ID: <20796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20796
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boot.crashDump.enable = true; is currently broken in 2 areas

1st: a04a7272aa38ada45e694281071b720d4abbd0df added a type of package to kernelPackages, but its an attribute set
2nd: ![image](http://i.imgur.com/3O6Ujc8.png)
kexec -p appears to not accept the kernel, so it never loads the crashdump kernel into memory

https://github.com/NixOS/nixpkgs/blob/release-16.09/nixos/modules/system/boot/kernel.nix
vs
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/crashdump.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20796
