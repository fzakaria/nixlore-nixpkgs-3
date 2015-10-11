From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chroot-env: simplify, clean directories structure
Date: Sun, 11 Oct 2015 14:03:30 +0000
Message-ID: <10320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10320
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes deprecated long ago `pkgs` option and redoes directory structure. Now it looks like this:
- `/usr/{bin,sbin,share,lib32,lib64,include}`
- `/{etc,var}`
- `/usr/lib` -- symlink to `/usr/lib32`
- `/{bin,lib32,lib64,lib}` -- symlinks to `/usr`

@bjornfor, you seem to use this infrastructure -- any suggestions/comments are welcome!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10320
base-commit: d6c83c30e684cb782ea487d0d3d2d992a9311b24
