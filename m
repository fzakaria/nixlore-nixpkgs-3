From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix the btrfs compile process so that pthread_cancel is linked
Date: Sun, 27 Oct 2013 09:26:26 +0000
Message-ID: <1127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1127
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the command `btrfs scrub start <filesystem>` attempts to invoke the pthread_cancel routine and ends with an error message about it being missing. This prevents `btrfs scrub status` from maintaining proper statistics about the running scrub. This change forces the btrfs progs to be compiled against libgcc_s, which bring in the pthread_cancel command.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1127
base-commit: 5580abd60a4b7f0ee7d4354ceb5a7281dd6ab305
