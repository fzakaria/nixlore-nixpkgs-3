From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.misc fails on unstable
Date: Sun, 02 Feb 2020 01:56:45 +0000
Message-ID: <79063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79063
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
This is related to https://github.com/NixOS/nixpkgs/pull/78713#issuecomment-581033325

The failing testcase is
```
machine: must succeed: [ -n "$(cat /sys/fs/cgroup/blkio/blkio.sectors)" ]
machine# cat: /sys/fs/cgroup/blkio/blkio.sectors: No such file or directory
machine: exit status 1
```

https://hydra.nixos.org/build/111173203

https://www.kernel.org/doc/html/latest/admin-guide/cgroup-v1/blkio-controller.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79063
