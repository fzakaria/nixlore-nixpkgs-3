From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/libvirtd-service: fix for garbage collected emulator paths"
Date: Fri, 13 Dec 2013 21:12:18 +0000
Message-ID: <1379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1379
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f52f9bf7cd922b54c874e5500a2c64277e57d417.

I get following errors with this commit applied:

```
dec 13 19:17:40 laptop libvirtd-pre-start[8951]: grep: /etc/libvirt/qemu/*.xml: No such file or directory
dec 13 19:17:40 laptop libvirtd-pre-start[8951]: sed: /etc/libvirt/qemu/*.xml ni mogoče prebrati: No such file or directory
dec 13 21:04:33 laptop libvirtd-pre-start[10397]: grep: /etc/libvirt/qemu/*.xml: No such file or directory
dec 13 21:04:33 laptop libvirtd-pre-start[10397]: sed: /etc/libvirt/qemu/*.xml ni mogoče prebrati: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1379
base-commit: ffb359cb57e26214559e7feaa810fc0563b7c1d9
