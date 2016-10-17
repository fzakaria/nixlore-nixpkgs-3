From: "anfelor" <anfelor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pmount isn't installed with suid root
Date: Mon, 17 Oct 2016 07:53:05 +0000
Message-ID: <19617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19617
X-GitHub-Login: anfelor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Apparently the suid hasn't been set for pmount. 

```
$ pmount /dev/sdb1
Error: this program needs to be installed suid root
```

I would consider this a bug, but it seems that it [was done on purpose](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/pmount/default.nix#L32). 
If so, I would appreciate a description of how to mount usb drives then on NixOS.
### Steps to reproduce

Install pmount and try to mount a usb drive
This happens both with nix-env installation and system-wide installation.
## Technical details
- System: (NixOS: 16.09)
- Nix version: 1.11.4
- Nixpkgs version: 16.09.680.4e14fd5

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19617
