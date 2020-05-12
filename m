From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresql: module depends on sudo
Date: Tue, 12 May 2020 19:28:37 +0000
Message-ID: <87695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87695
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PostgreSQL module [uses `sudo`](https://github.com/NixOS/nixpkgs/blob/d623b3cb071f87c59c2e5ccd73ed8ab74887445a/nixos/modules/services/databases/postgresql.nix#L334), but doesn't turn on or assert `security.sudo.enable`. I think it would be ideal to avoid the `sudo`  entirely here (I noticed this when switching to the new `security.doas` module on my system), but I don't know enough about Postgres to know what the best way to do that would be. The `postStart` script seems awfully elaborate; I wonder if how other distros accomplish this?

cc @thoughtpolice @danbst

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87695
