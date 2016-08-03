From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos: set default for boot.tmpOnTmpfs to true
Date: Wed, 03 Aug 2016 23:49:53 +0000
Message-ID: <17494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17494
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Mounting /tmp as a tmpfs keeps /tmp clean on boot and diminishes disk usage, which in turn can save power and increase lifetime of SSD devices. It is the default behavior on Fedora, Arch Linux, and Ubuntu.
###### Things done
- [x] Tested on NixOS with the nixos-unstable channel.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This currently uses the tmp.mount systemd unit, which has issues #14777 and #10670. It is perhaps preferable to wait for #14778 to be merged so that these issues are solved.

Since this is an incompatible change, I added an item to the release notes for 16.09.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17494
base-commit: 45c463d6f47c79d3ab2e67d005aae0a6e3634b3d
