From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A GNOME Shell extension breaks GNOME Shell
Date: Mon, 02 Oct 2017 15:04:39 +0000
Message-ID: <30022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30022
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If i have [this **system-monitor**](https://github.com/paradoxxxzero/gnome-shell-system-monitor-applet) GNOME Shell extension enabled, i cannot log in to GNOME desktop manager.

This behaviour is new in NixOS 17.09.  This extensions never worked under NixOS, but at least GNOME Shell didn't break because of it in NixOS 17.03.

### Steps to reproduce

Under GNOME Shell/desktop manager, go to the [extension's page](https://extensions.gnome.org/extension/120/system-monitor/) on https://extensions.gnome.org/ with [Web](https://wiki.gnome.org/Apps/Web) web browser and install-enable it.  Log out and try to log in again (to GNOME).  Logging-in fails, taking back to the login prompt.

## Technical details

* NixOS: `17.09.1455.b61d084c41 (Hummingbird)`
* Nix version: `1.11.15`
* Nixpkgs version: `17.09.1455.b61d084c41`
* Sandboxing enabled: `build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30022
