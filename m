From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fix inconsistent caching of VM xchg dirs
Date: Tue, 10 Mar 2020 16:02:26 +0000
Message-ID: <82258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82258
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xchg is advertised as a bidirectional exchange dir, but file content transfer from host to VM fails due to caching:
If a file is read in the VM and then modified on the host, subsequent re-reads in the VM can yield old, cached data.
This is caused by the use of 9p's `cache=loose` mode that is explicitly meant for read-only mounts.

## TODO
Would it be sensible to use `cache=mmap` [(doc)](https://www.kernel.org/doc/Documentation/filesystems/9p.txt) instead?

## Reproduce
[This script](https://gist.github.com/e3d38fcfa0201c9742092f50d2d297f9) reproduces the bug.

Ping @domenkozar, @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82258
base-commit: 46fcaf3c8a13f32e2c147fd88f97c4ad2d3b0f27
