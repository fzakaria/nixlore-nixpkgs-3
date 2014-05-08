From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/stage-1: Change the way we check btrfs filesystems
Date: Thu, 08 May 2014 09:13:01 +0000
Message-ID: <2566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2566
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, we attempt to fsck btrfs whether the checkJournalingFS option is specified or not. This patch respects that option as btrfs is a journaling filesystem. Additionally, if we are checking btrfs, we should use `btrfs check` instead of the fsck command.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2566
base-commit: b4df21469bedaa2b2543048beac00409a32ed809
