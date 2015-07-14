From: "doshitan" <doshitan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tarsnap-service: add persistent option for systemd timer
Date: Tue, 14 Jul 2015 23:21:02 +0000
Message-ID: <8823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8823
X-GitHub-Login: doshitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very useful for things like daily backups on a laptop (or any
not constantly running system) since one generally want them to happen
every day the system is awake regardless of if the machine was awake _at
the exact trigger time_. In order for this to work reliably, we wait
until we are sure we can connect to the server before backing up.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8823
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
