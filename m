From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre segfault on start on master
Date: Mon, 12 Sep 2016 11:46:39 +0000
Message-ID: <18535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18535
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Calibre segfault when starting. The same is true with the calibre-debug -g command.
calibre-debug --test-build show 2 failures and 5 errors

Calibre installed from git 

```
calibre --version  = calibre 2.66
```
### Steps to reproduce

run the `calibre` command
## Technical details

```
❯calibre-debug -g                                                                                                                      ~/.config
calibre 2.66  embedded-python: False is64bit: True
Linux-4.7.2-x86_64-with-glibc2.2.5 Linux ('64bit', 'ELF')
('Linux', '4.7.2', '#1-NixOS SMP Sat Aug 20 16:11:18 UTC 2016')
Python 2.7.12
Linux: ('', '', '')
[1]    25944 segmentation fault  calibre-debug -g                                                              
```

calibre-debug --test-build: [log](https://gist.github.com/nico202/8426ceabcf78d16d06ae0c509c01be9f)
- System: 16.09pre90254.6b20d5b (Flounder)
- Nix version: nix-env (Nix) 1.11.3
- Nixpkgs version: "16.09pre90254.6b20d5b"

edit: moved log to gist

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18535
