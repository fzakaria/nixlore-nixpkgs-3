From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Infinality module
Date: Sat, 26 Apr 2014 03:51:15 +0000
Message-ID: <2406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2406
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are many Infinality settings which are intended to be
user-configurable, but the Infinality settings resided in the read-only
Nix store. This module allows those options to be configured and
documents them. Some enviroment variables must also be set according to
the desired style to activate the Infinality FreeType patches. The many
style presets that ship with Infinality are exposed by this module.

@vcunat We talked about this last month. This is one of the modules I've been using for some time to properly control Infinality and Fontconfig. This module will fix the problem where Infinality was enabled in Fontconfig but disabled in FreeType. It defaults to "on" in both places, but disabling it in the module will now _actually_ disable it in Fontconfig.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2406
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
