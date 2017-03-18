From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Many i686 packages are not build with large file support
Date: Sat, 18 Mar 2017 18:40:04 +0000
Message-ID: <24016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24016
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the comments of https://github.com/NixOS/nixpkgs/pull/10181 for previous discussion.

In short, 32-bit programs that are not built with largefile support break in spectacular ways when executed on a 64-bit system running on a filesystem containing inode numbers above 32 bits. In particular, ext4 seems to be generally safe from this issue but e.g. XFS is not.

This issue isn't easy to solve. I suggest that we ignore the problem and wait until nobody cares about i686 support, then drop i686.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24016
