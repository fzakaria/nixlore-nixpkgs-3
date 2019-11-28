From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Strange `No space left on device` even though there is?
Date: Thu, 28 Nov 2019 19:46:28 +0000
Message-ID: <74524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74524
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`No space left on device`, when clearly there is (on the `/`) (according to `df -h`).

**Additional context**
Fresh-ish install on Nixos on VM with 6GB of RAM.

```
[root@nixos:~]# df -h
Filesystem      Size  Used Avail Use% Mounted on
devtmpfs        316M     0  316M   0% /dev
tmpfs           3.1G     0  3.1G   0% /dev/shm
tmpfs           1.6G  4.4M  1.6G   1% /run
tmpfs           3.1G  432K  3.1G   1% /run/wrappers
/dev/sda2        25G   16G  7.5G  69% /
tmpfs           3.1G     0  3.1G   0% /sys/fs/cgroup
/dev/sda1       500M   46M  455M  10% /boot
tmpfs           632M     0  632M   0% /run/user/175
tmpfs           632M     0  632M   0% /run/user/1000

[root@nixos:~]# echo "test" > test.txt
bash: test.txt: No space left on device
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74524
