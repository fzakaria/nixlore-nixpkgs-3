From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make-initrd.sh: Fix extracting initrd as non-root user
Date: Thu, 05 Dec 2013 01:36:16 +0000
Message-ID: <1326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1326
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A non-root user cannot extract cpio archives that have read-only directories
with subdirectories or files unless these files appear in the archive
before the read-only directory.

The fix is to pass the -depth option to find, so that the contents of
directories get archived before the directories.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1326
base-commit: ad90f2f0b88bbd7eaf624d9898489cd538cdb29d
