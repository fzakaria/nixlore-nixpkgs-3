From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Kernel_warning_about_zswap_during_boot_after_16.03_=E2=86=92_16?= =?utf-8?q?.09?=
Date: Mon, 12 Sep 2016 09:04:59 +0000
Message-ID: <18533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18533
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Switched from 16.03 to 16.09 and started seeing warnings about zswap early in the boot process. From the journal:

```
Sep 12 08:18:22 beta kernel: zswap: default zpool zbud not available
Sep 12 08:18:22 beta kernel: zswap: pool creation failed
```

Doesn't seem to cause any harm but it doesn't look very nice to start your computer and immediately get a kernel warning :-)

If this is expected with the switch from 16.03 to 16.09 then perhaps a mention in the release notes with instructions how to remove the warning?
### Steps to reproduce

I think using a typical 16.03 configuration.nix to boot 16.09 would cause this. I've only checked one computer.
## Technical details
- System: 16.09beta172.e3bdf6b (Flounder)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: 16.09beta172.e3bdf6b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18533
