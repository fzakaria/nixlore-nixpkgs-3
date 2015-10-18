From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/swap: refactor, add randomEncryption option
Date: Sun, 18 Oct 2015 19:18:46 +0000
Message-ID: <10464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10464
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds support for `randomEncryption` option for swap devices. When enabled, before activation swap device is formatted as a LUKS partition with a random key and mounted. Because this happens essentially on each boot (and LUKS headers are wiped just after opening), this breaks hibernate/resume capability, but gives you a guarantee that after shutdown there would be no way for anyone to get contents of your swap device from that session, ever.

I've also took an opportunity to refactor `swapDevices` option to use the new `types.submodule`.

Note: fixed "secretkey" passphrase should be good, because a passphrase is used to decrypt a header where an actual encryption key (random, generated during format) is contained. Those headers are wiped right after the device is opened. Please, correct me if I have understood something wrong!

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10464
base-commit: 80b1f3378d38c8c9bf7a21d2b5a16519f30314b4
