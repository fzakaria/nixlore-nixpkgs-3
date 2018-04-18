From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS cloud images should not include references to regulatory.db
Date: Wed, 18 Apr 2018 11:17:25 +0000
Message-ID: <39107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39107
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When booting an AWS NixOS machine `dmesg` contains:
```
[    4.161383] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
```
Kernel module cfg80211 contains this feature. 

See https://www.linuxquestions.org/questions/showthread.php?p=5814902#post5814902 for context.

Why is that kernel module loaded on the shipped 18.03 AWS image? 

### Steps to reproduce
I didn't try to create a minimal case, but I didn't explicitly enable wireless for example. I'd expect a mkDefault false for wireless configuration, which would then not load such kernel modules.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39107
