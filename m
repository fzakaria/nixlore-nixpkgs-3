From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Whisker Menu doesn't update after rebuild
Date: Wed, 01 Mar 2017 19:51:30 +0000
Message-ID: <23345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23345
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The "Whisker Menu" application launcher for XFCE (`xfce.xfce4_whiskermenu_plugin`) caches applications (originating from `.desktop` files) for as long as the process runs.

This is normally not a problem, because on a typical distribution the binary of an application will be replaced when a package is updated - however, because of the model that Nix uses, the application entry will silently keep pointing to an outdated version of the application after a rebuild.

Similarly, new applications don't appear in the menu until the Whisker Menu process is killed and restarted, reinitializing the cache.

I'm not sure how to fix this - a patch to Whisker Menu to rescan the .desktop files? Kill the plugin process after a rebuild and let XFCE restart it? Maybe there's a signal to trigger a cache reinitialization?

### Steps to reproduce

1. Install Whisker Menu
2. Add it to a panel
3. Open the menu, triggering a cache initialization
4. Do a rebuild, either installing a new package or updating an existing one
5. Open the menu again - the application entry will either be missing the application (when newly installed) or be pointing at an outdated version (when updated)

## Technical details

* System: 16.09.1772.6e17350 (Flounder)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "16.09.1803.40de598"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23345
