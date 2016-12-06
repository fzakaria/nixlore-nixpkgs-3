From: "yuchangyuan" <yuchangyuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kubelet fail to run /sbin/modprobe
Date: Tue, 06 Dec 2016 16:25:46 +0000
Message-ID: <20949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20949
X-GitHub-Login: yuchangyuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When try to use cephfs volume with kubernetes, the cephfs volume fail to mount.

### Steps to reproduce

create any pod with cephfs volume,  below are some examples:
[https://github.com/kubernetes/kubernetes/tree/master/examples/volumes/cephfs](url)

## Technical details

Something like below will appear in system log:
> kubelet[2087]: Output: sh: /sbin/modprobe: No such file or directory

* System: NixOS 16.09.1024.c859ea0 (Flounder)
* Nix version: nix-env (Nix) 1.11.4 
* Nixpkgs version: 17.03pre96298.b09435e(I use unstable version of kubernetes package)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20949
