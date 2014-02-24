From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: add Tarsnap backup service module
Date: Mon, 24 Feb 2014 04:24:17 +0000
Message-ID: <1823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1823
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a simple module for Tarsnap backups, based on cron and systemd. It creates a systemd service tuned to the specified config, and just uses cron to periodically launch the service. This also makes it trivial to launch backups on demand.

At the moment it defaults to doing backups once per day of the specified directories using an archive name of `nixos-<TIMESTAMP>`. The prefix should probably be configurable I suppose, which I might add soon.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1823
base-commit: cba5d36df1649d028bb6d6265c0ec90989147dfa
