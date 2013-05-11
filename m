From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fixupPhase breaks symlinks to manpages
Date: Sat, 11 May 2013 16:15:41 +0000
Message-ID: <523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixupPhase in stdenv gzips manpages in $out/share/man. However, symlinks to those manpages are not updated (e.g. in e2fsprogs, there is a symlink "mkfs.ext4.8" to "mke2fs.8"). fixupPhase should update those symlinks as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523
