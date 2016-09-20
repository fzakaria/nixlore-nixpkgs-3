From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slack URL handler
Date: Tue, 20 Sep 2016 15:34:36 +0000
Message-ID: <18791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18791
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

These are magic sign-in URLs. It would be a nice enhancement to the slack package to include the support files for that. It may already have pieces of it but support seems broken or incomplete.

Even with slack installed; firefox, chromium, and xdg-open do not understand slack:// URLs.  Firefox just says the address wasn't understood and chromium attempts to use xdg-open, which chokes on it and opens a browser window.

The slack.desktop entry does reference a URL handler (which xdg-mime sees) but the package may not have adequate support files to hook register this x-schema-handler to the environment.

slack.desktop:

```
[Desktop Entry]
Name=Slack
Comment=Slack Desktop
GenericName=Slack Client for Linux
Exec=/usr/bin/slack --disable-gpu %U
Icon=/usr/share/pixmaps/slack.png
Type=Application
StartupNotify=true
Categories=GNOME;GTK;Network;InstantMessaging;
MimeType=x-scheme-handler/slack;
```

```
$ xdg-mime query default x-scheme-handler/slack
slack.desktop
```

```
$ xdg-open slack://x
/run/current-system/sw/bin/xdg-open: line 656: : command not found
```
### Steps to reproduce
- Install slack.
- Try to open a slack URL via firefox, chromium, or xdg-open.

Workaround is that i just use slack slack:// for any urls I get.
## Technical details
- System: 16.03.1287.6ac7ffd (Emu) 
- Nix version:nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.1287.6ac7ffd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18791
