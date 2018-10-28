From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ranger: NameError: name 're' is not defined
Date: Sun, 28 Oct 2018 21:57:19 +0000
Message-ID: <49372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49372
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`ranger` crashes on start:
```
❯ ranger /mnt/stick/
ranger version: ranger-master 1.9.1
Python version: 3.6.6 (default, Jun 27 2018, 05:47:41) [GCC 7.3.0]
Locale: en_US.UTF-8
Traceback (most recent call last):
  File "/nix/store/v4z90cjcbnyj584432d5fdr69n6dz5sg-ranger-1.9.1/lib/python3.6/site-packages/ranger/core/main.py", line 120, in main
    load_settings(fm, args.clean)
  File "/nix/store/v4z90cjcbnyj584432d5fdr69n6dz5sg-ranger-1.9.1/lib/python3.6/site-packages/ranger/core/main.py", line 350, in load_settings
    import commands as commands_custom
  File "/home/asymmetric/.config/ranger/commands.py", line 348, in <module>
    class setlocal(set_):
  File "/home/asymmetric/.config/ranger/commands.py", line 353, in setlocal
    PATH_RE = re.compile(r'^\s*path="?(.*?)"?\s*$')
NameError: name 're' is not defined
ranger crashed. Please report this traceback at:
https://github.com/ranger/ranger/issues
```
### Steps to reproduce
```
$ nix-shell -p ranger
$ ranger
```
## Technical details
```
❯ nixos-version
18.09.892.c06f5302f63 (Jellyfish)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49372
