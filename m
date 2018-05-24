From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide XFCE module for xfce-keyboard-shortcuts.xml
Date: Thu, 24 May 2018 14:18:07 +0000
Message-ID: <41025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41025
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Package `xfce` does not provide a module for the customization of keyboard shortcuts. 

Motivation: Keyboard shortcuts are exactly the sort of thing one might want to persist between machines, so reifying them in a Nix configuration file seems like the right thing to do.

## Technical details

On my machine there is a `xfce4-keyboard-shortcuts.xml` file at this location:
```
/nix/store/pd6g8yr5jal7f4m3v4ln8hddr75jkmqi-system-path/etc/xdg/xfce4/xfconf/xfce-perchannel-xml/xfce4-keyboard-shortcuts.xml
```

Presumably there could be NixOS module that creates `/etc/xdg/xfce4/xfconf/xfce-perchannel-xml/xfce4-keyboard-shortcuts.xml`. However XFCE might not pick it up yet from there. It might need different configure flags to look i.e. `--sysconfdir=/etc` to look into `/etc`.

There is some discussion happening at [this StackExchange question](https://unix.stackexchange.com/questions/445035/can-xfce-shortcuts-be-specified-in-a-configuration-nix-file). I have lifted parts of this ticket from comments by users @Mic92 ( :wave: ) and @emmanuelrosa ( :wave: ).

I am eager to help provide this module, but I will need a bit of mentorship since I am completely new to Nix and NixOS.

Please advise. Thank you!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41025
