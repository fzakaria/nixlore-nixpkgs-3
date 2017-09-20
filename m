From: "lambdafu" <lambdafu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdenlive: can't find frei0r-plugins (and other missing dependencies)
Date: Wed, 20 Sep 2017 21:07:14 +0000
Message-ID: <29614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29614
X-GitHub-Login: lambdafu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

kdenlive can't find the frei0r-plugins for effects.  The effects menu is empty.  I am using kdenlive without KDE using the following package list:

```
    kdenlive kinit frei0r breeze-icons dvdauthor vlc cdrkit 
```

You can also check under Settings->Run Config Wizard.

The kinit package is needed to be able to add video clips (otherwise you get an error about klauncher). The config wizard complains about the missing breeze icons, dvdauthor, vlc and cdrkit, but at least installing them seems to work.  For frei0r, I could not find a workaround (even munging LD_LIBRARY_PATH didn't do anything for me).

## Technical details

* System: 18.03.git.799435b (Impala)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: 18.03.git.799435b7ca
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29614
