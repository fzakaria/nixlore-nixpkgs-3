From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos: mpd: fixes and socket activation
Date: Thu, 08 Jan 2015 17:28:30 +0000
Message-ID: <5644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5644
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setting group to audio in mpd config fixes alsa permissions issues
use real-time priority configuration from upstream
move client socket configuration to systemd, use socket activation

My first concern was fixing ALSA permissions problems, but then I looked at upstream's systemd files.
Socket activation is cool and boots a system a little faster, but I can revert that if people don't like it.

@dmalikov you touched the network config last, are you ok with socket activation?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5644
base-commit: d8cd5d34aeae52487f304844b2f46cdb87c942c1
