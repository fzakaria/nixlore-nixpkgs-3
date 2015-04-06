From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Check if /proc/sys/kernel/hotplug exists before writing
Date: Mon, 06 Apr 2015 07:25:12 +0000
Message-ID: <7204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7204
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a kernel without `CONFIG_UEVENT_HELPER` set is used with NixOS, the file `/proc/sys/kernel/hotplug` does not exist. Before writing to it to disable this deprecated mechanism, we have to ensure it actually exists because otherwise the activation script will fail.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7204
base-commit: 05a9e34f8a28870fb158650446a61990c9c7b5d5
