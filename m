From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (Not sure how to reproduce) On one of my accounts, Firefox doesn't appear in the Gnome application list
Date: Tue, 13 Dec 2016 05:29:27 +0000
Message-ID: <21113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21113
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In Gnome, if I click "show applications" on the dock, firefox isn't in the list of applications, and if I press the super (windows) key and search for "firefox", the only option is "Search the web for firefox".

Why I expect firefox should be there:
* I'm using release-16.09, and have `firefox` in `environment.systemPackages`.
* `firefox.desktop` seems to be in the right place. This is from a terminal in my Gnome session:
```
$ echo $XDG_DATA_DIRS
/home/falsifian/.nix-profile/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
$ cat /run/current-system/sw/share/applications/firefox.desktop 
[Desktop Entry]
Type=Application
Exec=firefox %U
Icon=firefox
Comment=
Terminal=false
Name=Firefox
GenericName=Web Browser
MimeType=text/html;text/xml;application/xhtml+xml;application/vnd.mozilla.xul+xml;x-scheme-handler/http;x-scheme-handler/https;x-scheme-handler/ftp
Categories=Application;Network;WebBrowser;

```

Closest existing issue I could find is #19934.

### Steps to reproduce

I'm not sure how to reproduce this. When I add a new user to my system, that user sees firefox in the Gnome application list.

(Old steps to reproduce:)
* In `configuration.nix`, add firefox to `environment.systemPackages` and set `desktop.gnome3.enable = true`.
* Log in
* Press the super/windows key and type "firefox" in the search box; observe only "Search the web for firefox" and no actual Firefox application.
* In the dock, press "show applications" and see no firefox listed.

## Technical details

* System: `16.09.1229.f52eaf4 (Flounder)`
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `"16.09.1229.f52eaf4"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21113
