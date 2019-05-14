From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon: can't click on main screen
Date: Tue, 14 May 2019 13:52:11 +0000
Message-ID: <61493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61493
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I disconnected the 2 external displays from my L470 Thinkpad to workaround https://github.com/NixOS/nixpkgs/issues/60082. After logging in and not loose my session, i connected the displays again. The windows are organized like before. Only issue is that i can't click on the main screen (notebook internal).

On every click (on desktop, dock or any open window) i get this errors in log:

```
May 14 15:39:18 ethmoid .wingpanel-wrap[28534]: gtk_widget_get_allocation: assertion 'GTK_IS_WIDGET (widget)' failed
May 14 15:39:18 ethmoid .wingpanel-wrap[28534]: gtk_widget_get_parent: assertion 'GTK_IS_WIDGET (widget)' failed
May 14 15:39:18 ethmoid .wingpanel-wrap[28534]: gtk_widget_get_allocation: assertion 'GTK_IS_WIDGET (widget)' failed
```

This is even the case when a window is only partly shown on the main screen and the rest on another screen! The area on the other screen works normally, the area on the main screen don't react to clicks.

I can use ALT + TAB so select a window on the main screen and use it then with the keyboard! I can for example open a new window of my text editor, but even the new window on the main screen is not clickable.

I opened the Applications menu with SUPER + SPACEBAR. I was able to use the mouse there! I opened my text editor from there again. 2 new windows where restored from another session. After that i was able to use the mouse normally.

I used the same way to login this morning and don't had this issue.

@worldofpeace 

### Steps to reproduce



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.40, NixOS, 19.03.172496.3e7300cf049 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172496.3e7300cf049, nixos-hardware, nixos-unstable-19.09pre178795.2ec5e9595be"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61493
