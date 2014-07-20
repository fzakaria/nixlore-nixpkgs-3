From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Rsync release
Date: Sun, 20 Jul 2014 18:14:24 +0000
Message-ID: <3326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3326
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rsyncd service at release-14.04 does not work if a group id is not specified globally or per-export.
When a client connects the daemon attempts to use the permissions 'nobody:nobody' when accessing the export, and it fails because 'nobody' is not a valid group. This PR builds our version of the 'nobody' group, 'nogroup' into rsync.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3326
base-commit: 6c4b4c146f1440e53616ebbda200ea0fc3976847
