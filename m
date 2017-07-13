From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /nix/store is writable inside root nix-shell
Date: Thu, 13 Jul 2017 21:07:49 +0000
Message-ID: <27362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27362
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Inside a nix-shell, but as root only, `/nix/store` is a rw bind mount


### Steps to reproduce

```
$ grep store /proc/self/mountinfo  
25 24 254:2 /nix/store /nix/store ro,relatime shared:13 - ext4 /dev/disk/by-uuid/f2eb657e-4c6c-4a53-b3db-67d1c4f7812d rw,data=ordered
$ nix-shell -p bash --run "grep store /proc/self/mountinfo" 
25 24 254:2 /nix/store /nix/store ro,relatime shared:13 - ext4 /dev/disk/by-uuid/f2eb657e-4c6c-4a53-b3db-67d1c4f7812d rw,data=ordered
$ sudo -s
[sudo] Mot de passe de root : 
# grep store /proc/self/mountinfo
25 24 254:2 /nix/store /nix/store ro,relatime shared:13 - ext4 /dev/disk/by-uuid/f2eb657e-4c6c-4a53-b3db-67d1c4f7812d rw,data=ordered
# nix-shell -p bash --run "grep store /proc/self/mountinfo"
178 151 254:2 /nix/store /nix/store rw,relatime shared:13 - ext4 /dev/disk/by-uuid/f2eb657e-4c6c-4a53-b3db-67d1c4f7812d rw,data=ordered
```


## Technical details

* System: NixOS 17.03.1368.cb90e6a036 (Gorilla)
* Nix version:  1.11.10
* Nixpkgs version: 17.03.1368.cb90e6a036
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27362
