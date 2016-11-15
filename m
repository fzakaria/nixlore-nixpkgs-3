From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clamav service: refactor
Date: Tue, 15 Nov 2016 03:49:44 +0000
Message-ID: <20421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20421
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Sync systemd units with upstream. Upstream uses SIGUSR2 instead of SIGHUP to reload the clamd service.

* Convert freshclam service to a oneshot service activated by a systemd timer. This way we can make clamd wait for freshclam to finish fetching the virus database before failing to start if the database doesn't exist yet.

* Fixes console tools to work as expected as they require hardcoded config file locations.

cc @spacekitteh @qknight @Phreedom

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20421
base-commit: 02e9c88d778b06909d4ef5a2e7e417aaeecb89a7
