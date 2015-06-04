From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zfs: Fix systemd warning
Date: Thu, 04 Jun 2015 15:37:31 +0000
Message-ID: <8175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8175
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `zfs-share` service was trying to execute the `rm` binary, but it
was providing an invalid `/bin` path.

This should fix #8171.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8175
base-commit: f1d465f429252d7c58a920ad9d7ee93e34e7fad9
