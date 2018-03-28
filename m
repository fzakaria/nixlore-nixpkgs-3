From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/monit: reload monit if config changes
Date: Wed, 28 Mar 2018 21:59:23 +0000
Message-ID: <38019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38019
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, if `monit.config` changes, the monit service would not reload it. This commit adds a systemd path and unit to check for changes and reload if the config file changes.

I'm not sure if this is the right way to do this. It seems kind of hacky that it isn't an activation script. I think most services accomplish this kind of reloading/restarting by having the configuration file passed as a parameter to the service in `ExecStart`, but we cannot do this because Monit expects the configuration file to have mode `400`, which is not possible for a file directly in the nix store.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38019
base-commit: 9acdfbfd7280f7ae45411e2f3c005269dc053e78
