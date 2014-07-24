From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/munin: change activationScript to preStart script
Date: Thu, 24 Jul 2014 10:24:56 +0000
Message-ID: <3359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3359
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All activation scripts run in serial upon boot and nixos-rebuild switch
etc., in contrast to preStart which run before a service starts, and can
run in parallel with other services.

The munin(-node) activation script is particularly slow. Change it to a
preStart script so that it can run in parallel with other services and
not slow down boot (or nixos-rebuild switch).

This reduces (repeated) "nixos-rebuild test" time from ~16 seconds to ~8
on my (old) laptop.

CC: @iElectric  -- I assume you approve, but just in case... I don't remember why we ended up using an activationScript in the first place...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3359
base-commit: 0852d9e3643458ebd435b366bb3ecd79b0f47400
