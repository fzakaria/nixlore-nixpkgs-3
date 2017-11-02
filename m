From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't unpack cudatoolkit on Ubuntu due to systemd per-user tmpfs sizing
Date: Thu, 02 Nov 2017 14:03:53 +0000
Message-ID: <31133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31133
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When upgrading to use `release-17.09` with Nix on Ubuntu 16.04, I noticed that I can no longer install `cudatoolkit` with nix. I get `No space left on device`, despite having lots of disk space.

After investigating with `watch -n0.5 df -h`, I found that during the decompression performed by the cudatoolkit installer, and reading [this](https://askubuntu.com/questions/855740/how-do-i-increase-size-of-per-user-tmpfs-partition-run-user-id) I figured that the problem is that systemd creates a per-user tmpfs with 10% of the RAM, and the cudatoolkit unpacker uses that as a temporary unpack destination.

In my case the dir is `/run/user/1000`, I have 32 GB RAM, so it's ~3 GB in size, which is not enough for the cudatoolkit in 17.09.

I worked around the problem by raising to `RuntimeDirectorySize=20%` in `/etc/systemd/logind.conf`.

But it seems we should have some story for this, or at least a warning, or tell cudatoolkit and other packages that have large amounts of data to unpack to not use this small systemd tmpfs.

For systems with 4GB RAM (those are still sold to consumers), it seems impossible to install cudatoolkit.

## Technical details

* System: Ubuntu 16.04
* Nix version: 1.11.14
* Nixpkgs version: commit 0f9ab62873e0d7c0adaaa5234ffd70cd3a42ba18
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31133
