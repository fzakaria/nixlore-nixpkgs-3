From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PostgreSQL cannot be reloaded in place for routine configuration changes
Date: Fri, 23 Jan 2015 11:46:02 +0000
Message-ID: <5915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5915
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way we have `services.postgresql` set up currently prohibits in-place reloading (`kill HUP`) of postgres, which is doable for a lot of routine configuration changes (e.g., new `pg_hba` rules). We've put ourself into a hole by symlinking `postgresql.conf` at service startup, so just doing `nixos-rebuild` with `reloadIfChanged = true; restartIfChanged = false;` won't work, because it just reloads the current configuration rather than the new one.

One idea would be to re-symlink on reload. Another might be to copy the configuration files around at system activation time.

Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5915
