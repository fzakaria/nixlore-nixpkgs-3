From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xfig: Fix build failure on staging now visible due to #7524
Date: Sat, 27 Jun 2015 16:36:05 +0000
Message-ID: <8527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8527
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first 'find' command in postUnpack that attempts to add +x
permissions fails, because the +x permission is needed by the find
itself, and with the xargs method it's added too late.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8527
base-commit: e6ca18e9bfd50cc4340b716cae752742b4f9461d
