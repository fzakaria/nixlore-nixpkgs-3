From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS lacks linux modules.builtin file
Date: Mon, 10 Oct 2016 12:41:38 +0000
Message-ID: <19426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19426
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On Ubuntu (and presumably all major distros), the file `/lib/modules/$(uname -r)/modules.builtin` lists the drivers/modules that are statically built into the kernel. On NixOS there is no such file. The closest is `/run/current-system/kernel-modules/lib/modules/4.4.23/modules.builtin.bin` (note the .bin suffix), but that file is empty. 
### Steps to reproduce

```
$ ls -l /run/current-system/kernel-modules/lib/modules/4.4.23/modules.builtin   # I expected this file to exist
ls: cannot access '/run/current-system/kernel-modules/lib/modules/4.4.23/modules.builtin': No such file or directory
$ ls -l /run/current-system/kernel-modules/lib/modules/4.4.23/modules.builtin.bin
-r--r--r-- 1 root root 0 Jan  1  1970 /run/current-system/kernel-modules/lib/modules/4.4.23/modules.builtin.bin
```
## Technical details
- System: NixOS 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19426
