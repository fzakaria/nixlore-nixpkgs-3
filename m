From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS installer leaves dangling gcroot pointers
Date: Mon, 23 Mar 2020 12:35:08 +0000
Message-ID: <83207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83207
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On OS Images that we build I always have:
```
$ ls /nix/var/nix/gcroots
lrwxrwxrwx 1 root root   32 Apr 14  2019 profiles -> /build/root/nix/var/nix/profiles
```
and on installs that I have on my machines I always have
```$ ls /nix/var/nix/gcroots
lrwxrwxrwx 1 root root   32 Apr 14  2019 profiles -> /mnt/root/nix/var/nix/profiles
```

these are dangling pointers that are somehow created during installation and images building process. 

Furthermore, they seem redundant as recently an (undocumented) feature has been added to nix that makes `/nix/var/nix/profiles` a direct gcroot even without symlink. I have a feeling this bug has been introduced with this change

https://github.com/NixOS/nix/issues/3060


**To Reproduce**
Steps to reproduce the behavior:
1. Install NixOS or boot a NixOS cloud image

**Expected behavior**
No dangling pointers

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83207
