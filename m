From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [RFC] makeInitrd main derivation name
Date: Sun, 10 Feb 2019 15:41:29 +0000
Message-ID: <55523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55523
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`pkgs.makeInitrd` always has the same `name`, and the same filename inside.

### Steps to reproduce

Build NixOS with `copyKernels`, look into `/boot/kernels`

I think it would be sometimes more convenient if the kernel version would be clear for each `initrd` (which is actually initramfs). I think it would be better to literally include the `kernel.name` as a suffix to `name`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55523
