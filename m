From: "nihilx7e3" <nihilx7e3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam fails to find Steam directory if user moves it.
Date: Sun, 26 Feb 2017 00:38:52 +0000
Message-ID: <23198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23198
X-GitHub-Login: nihilx7e3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If the user moves their Steam directory (usually `$HOME/.local/share/Steam`) Steam will show the usual dialog with the buttons "Reinstall" & "Search".  However, if the user clicks "Search" so they can point Steam to their real Steam directory, the box will just close & the error `(zenity:<pid-of-zenity-before-it-crashed>): GLib-GIO-ERROR **: No GSettings schemas are installed on the system`

A workaround I found while digging through Steam's files is to manually set all broken symlinks under `$HOME/.steam/` & `$HOME/.steampath` to a valid steam directory, which "reinstalls" Steam.

### Steps to reproduce

1. Move Steam directory
2. Start Steam
3. Click "Search"
4. Watch Steam crash.

## Technical details

* System: 17.03pre101839.53a2baa (Gorilla)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: 17.03pre101839.53a2baa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23198
