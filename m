From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slow boot after "openssl: 1.0.1t -> 1.0.1u, 1.0.2h -> 1.0.2i, 1.1.0 -> 1.1.0a"
Date: Sat, 24 Sep 2016 23:16:35 +0000
Message-ID: <18939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18939
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since the most recent openssl upgrade, "openssl: 1.0.1t -> 1.0.1u, 1.0.2h -> 1.0.2i, 1.1.0 -> 1.1.0a", (on release-16.09: f155746efdbea659e4916a6fbecaa02b6eba8e56, but in reality 2a67ff421ac343be7638f84a2441d2709c4ad136 as ``pythonPackages.cryptography` doesn't build at the commit that does the upgrade), NixOS boot really slowed down between the "after exiting GRUB menu" and "actually having loaded the kernel" (AFAICT).

The first text seen on the display after exiting the GRUB boot menu is:
```
early console in decompress_kernel
input_data: 0x0000....
input_len: 0x0000...
output: 0x0000...
output_len: 0x0000...
run_size: 0x0000...
KASLR disabled by default...
```
With a pre openssl upgrade boot, this text appears instantly. However, _after_ the upgrade, I can see the addresses being printed one character at a time, overall quite slow. In total, I think the extra wait is about 20 seconds.

See the following videos comparison of boot time:

Normal boot: https://bforsman.name/nextcloud/index.php/s/ObtD4pJd60hOtO4
Slow boot (after openssl upgrade): https://bforsman.name/nextcloud/index.php/s/RvmW2ybMJVA7kZm

Why does this happen? Can we do anything about it? Is it just my hardware?
### Steps to reproduce

Build NixOS 16.09 from 3faa03f87fb9b82b0b5b8b93d5c009a81130d535 as a reference (pre openssl upgrade / normal boot speed). Then build 2a67ff421ac343be7638f84a2441d2709c4ad136 and watch how slow the boot is between exiting the GRUB menu and seeing the `<<< NixOS Stage 1 >>>` header.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18939
