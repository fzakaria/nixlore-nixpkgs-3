From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: add support for Ubuntu Fan Networking
Date: Sun, 09 Aug 2015 23:34:10 +0000
Message-ID: <9188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9188
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This provides patches (for iproute2 and the kernel) to support [Ubuntu Fan Networking](https://wiki.ubuntu.com/FanNetworking).

This is currently based off of the latest nixos-unstable channel; if you'd like to play around with this, it shouldn't require rebuilding too many packages.

A note about `ubuntu-fan-4.0.patch` and `ubuntu-fan-4.1.patch`: when this is ready to merge, I'll rebase onto master, remove the former and keep the latter. The master branch has iproute 4.1.1, which requires a slightly different patch than version 4.0.0.

I'm currently patching `iproute` and `linux_3_18` unconditionally; that's only temporary while I'm testing things out.

For reference:
- The LaunchPad bug: https://bugs.launchpad.net/ubuntu/+source/ubuntu-fan/+bug/1470091
- The repository from which the kernel patch was derived: http://kernel.ubuntu.com/git/ubuntu/ubuntu-vivid.git
  - [f3c956096902669c3529cb01d40deb0c759ed94f](http://kernel.ubuntu.com/git/ubuntu/ubuntu-vivid.git/patch/?id=f3c956096902669c3529cb01d40deb0c759ed94f)
  - [4ea8011656dfdd76e7a2391bdad47c06f85a9d02](http://kernel.ubuntu.com/git/ubuntu/ubuntu-vivid.git/patch/?id=4ea8011656dfdd76e7a2391bdad47c06f85a9d02)
- The repository from which the iproute patch was derived (bzr revisions 18 and 19): https://code.launchpad.net/~ubuntu-branches/ubuntu/vivid/iproute2/vivid-proposed

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9188
base-commit: 18597ff6588402c0c3b11e71e6ab81a4fee81595
