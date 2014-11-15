From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Starting container a second time breaks
Date: Sat, 15 Nov 2014 11:59:34 +0000
Message-ID: <4989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4989
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi - can anyone reproduce this?

Starting a container for the first time works, but the second time it
fails because systemd-nspawn wants to create directories before bind
mounting them.

How to reproduce
```
nixos-container create example
nixos-container start example
nixos-container stop example
nixos-container start example # <-- fails
```
The reason can be found by attaching strace to pid 1:
```
strace -s 300 -f -p 1 2> /tmp/example
```
which shows:
```
[pid  8657] stat("/var/lib/containers/t5/nix/var/nix/gcroots", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
[pid  8657] mkdir("/var/lib/containers/t5/nix/var/nix/gcroots", 0755) = -1 EEXIST (File exists)
[pid  8657] writev(2, [{"Failed to create mount point /var/lib/containers/t5/nix/var/nix/gcroots: File exists", 84}, {"\n", 1}], 2) = 85
[pid  8657] exit_group(1)               = ?
[pid  8657] +++ exited with 1 +++
```
Running the following before starting the container again fixes the issue:
```
rmdir /var/lib/containers/t5/nix/var/nix/gcroots/ /var/lib/containers/t5/nix/var/nix/profiles/ /var/lib/containers/t5/nix/store/ /var/lib/containers/t5/nix/var/nix/db/ /var/lib/containers/t5/nix/var/nix/daemon-socket/ 
```
systemd code in question:

http://cgit.freedesktop.org/systemd/systemd/tree/src/nspawn/nspawn.c (see line ~760)
```
[root@testmachine:~]# nixos-version 
14.11pre-git (Caterpillar)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4989
