From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: disable vsyscalls by default
Date: Fri, 28 Apr 2017 15:27:16 +0000
Message-ID: <25289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25289
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the CONFIG_LEGACY_VSYSCALL_NONE description:

>   There will be no vsyscall mapping at all. This will eliminate any risk of
   ASLR bypass due to the vsyscall fixed address mapping. Attempts to use the
   vsyscalls will be reported to dmesg, so that either old or malicious
   userspace programs can be identified.

Users that rely on the old behavior can enable it at boot time via
`boot.kernelParams = [ "vsyscall=emulate" ]` (or `native` for the bold).

This change is on the paranoid side, as `vsyscall=emulate` is intended to
be safe in the sense that an attacker shouldn't be able to benefit from
knowing the address mapping ahead of time.


An alternative to this is to just add `vsyscall=none` to the hardened profile. Either way is fine by me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25289
base-commit: c03d1df5b8556b971654a5bc3abe10c5a6813089
