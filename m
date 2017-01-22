From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Disable conntrack helper autoloading by default
Date: Sun, 22 Jan 2017 16:35:35 +0000
Message-ID: <22034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22034
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Connection tracking helper autoloading was disabled by default in the Linux kernel since 4.7 and poses a security risk if not configured properly. This PR syncs this default setting with NixOS.

https://git.kernel.org/cgit/linux/kernel/git/stable/linux-stable.git/commit/?id=486dcf43da7815baa615822f3e46883ccca5400f

This broke our NAT tests because they were testing active FTP and thus relying on the ftp connection tracking helper. ~This test was removed.~ We have a new test for conntrack helpers.

Additionally, as all our Linux kernels support connection tracking helper autoloading, this feature was removed from our kernel expressions.

cc #21974

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22034
base-commit: 129e90a4226839ab3689d98acaea05f88add3064
