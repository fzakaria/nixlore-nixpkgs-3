From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE help pages broken
Date: Sun, 26 Feb 2017 06:50:09 +0000
Message-ID: <23201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23201
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If you hit F1 in a KDE app on release-16.09, the help browser comes up with the following error (including the &lt;br&gt; tag split across lines):
```
The requested help file could not be parsed:<br 
/>/run/current-system/sw/share/doc/HTML/en//dolphin/index.docbook
```
The mentioned file does exist and appears to be a valid docbook document, so perhaps that newline has something to do with it?

### Steps to reproduce

Run KDE 5 on nixos 16.09.  In Dolphin or Konqueror (or probably any KDE app), hit F1 or use the Help menu to bring up the help browser.  Notice that most of the pages are broken.

## Technical details

* System: NixOS 16.09
* Nix version: 1.11.6
* Nixpkgs version: 16.09pre-git (at ec7a66c035fa5fd3225d42afdc50c2d212a17f85 with a few local patches)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23201
