From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fstab "user" and "users" options need setuid mount/umount commands
Date: Mon, 14 Sep 2015 02:52:04 +0000
Message-ID: <9848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9848
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the "user" and "users" fstab mount options, that let users mount predefined mount points without authenticating, don't work on NixOS because mount and umount from util-linux need to be setuid.  It seems to be standard to install these with setuid (I looked at Gentoo and Debian).  Any objections to making them so on NixOS?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9848
