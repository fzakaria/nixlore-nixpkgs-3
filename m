From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] net-snmp: fix mnttab path when built under chroot
Date: Tue, 15 Dec 2015 12:51:27 +0000
Message-ID: <11739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11739
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the configure script checks for the presense of /etc/mtab to decide which one to use at run-time, the chroot lacks one and its just a symlink under modern linux installs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11739
base-commit: b941f3b4d281f0f348e968d11f8e9b8947fe9683
