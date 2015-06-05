From: "lostdj" <lostdj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bittorrentsync: fix storage_path.
Date: Fri, 05 Jun 2015 15:39:46 +0000
Message-ID: <8193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8193
X-GitHub-Login: lostdj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this path is a symlink, btsync won't be able to read it if it's not ending with "/".

As seen in https://github.com/NixOS/nixpkgs/commit/f02d4ec9ed39694e04aa52937a9f73e217aff7f8
Broken in https://github.com/NixOS/nixpkgs/commit/0539ed477151a3adfff5012cabff0527a9a8c0bb

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8193
base-commit: a70d0275e27d5a26719cd53fa279a854819caf16
