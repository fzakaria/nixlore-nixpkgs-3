From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use EnvironmentFile when passing environment into systemd services
Date: Wed, 15 Feb 2017 13:33:31 +0000
Message-ID: <22829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22829
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd unit files have a maximum line length of 2048 characters and it's fairly easy to trip that by putting more than a handful of Nix paths into your service's `path` field, since `path` just expands to `Environment` right now. Switching all Nix-managed environment to `EnvironmentFile` would get us past that limitation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22829
