From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zfs:Always import from /dev/disk/by-id
Date: Sat, 12 Dec 2015 20:51:06 +0000
Message-ID: <11668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11668
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, ZFS looks in /dev for the device nodes for its pools.

This easily breaks. There are a couple of failure modes, at least one of them disastrous: If you lose a disk from the pool, and the device nodes are renamed, then ZFS will claim that all data is corrupt and refuse to import the pool until you can change the names back, something which may or may not be possible. It's also very difficult for users to guess that this is the problem.

The canonical solution is to use the device nodes in /dev/disk/by-id instead, which is what this patch should do.

Unfortunately, I don't know how to test it. Any guidance? My system is running 15.09-small, which isn't going to change, but I'd like to pull it there anyway.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11668
base-commit: e2833a8841c8e3653511bd2c0c39fa1ab5faa6c6
