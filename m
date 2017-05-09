From: "tripokey" <tripokey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i3 config generation uses absolute path for dmenu_run in nix store
Date: Tue, 09 May 2017 05:12:39 +0000
Message-ID: <25633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25633
X-GitHub-Login: tripokey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The i3 window manager generates a default configuration containing an absolute path to dmenu_run:
bindsym $mod+d exec /nix/store/fslvwld2p4vrjrlvrhls9jgns8i0n6j5-dmenu-4.6/bin/dmenu_run

This needs to be manually corrected when that path is garbage collected after an upgrade.


### Steps to reproduce

1. Install and set i3 as window manager.
2. Start an i3 session and let it generate a config file in .config/i3


## Technical details

* System: 17.03.902.536d3cac2e (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.1123.4a7a03913d"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25633
