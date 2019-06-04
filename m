From: "Echaleon" <Echaleon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support for ZFS Systemd Mount generator
Date: Tue, 04 Jun 2019 03:37:54 +0000
Message-ID: <62644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62644
X-GitHub-Login: Echaleon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently, support for a systemd mount generator landed in ZFS stable, and support for it is present in both 0.7.13 and 0.8.0. It's fairly simple to use, and works successfully on Arch, though it doesn't (yet) support encrypted datasets, though it's fairly easy to write your own unit file.

The benefit of this is that it allows the use of native ZFS mountpoints, streamlining administration. Using it is fairly simple, with just a few lines of code: https://zfsonlinux.org/manpages/0.7.13/man8/zfs-mount-generator.8.html

Relevant issues and merge requests:
https://github.com/zfsonlinux/zfs/pull/7329
https://github.com/zfsonlinux/zfs/issues/8750
https://github.com/zfsonlinux/zfs/pull/8848

I've used this on Arch and it works wonderfully. I would try and do the integration myself, but my nix skills are not up to par yet.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62644
