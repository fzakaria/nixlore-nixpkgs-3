From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome-pomodoro: Fix build for 3.16
Date: Tue, 09 Jun 2015 11:53:03 +0000
Message-ID: <8243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8243
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pomodoro seems to be broken with Gnome 3.16. This PR updates pomodoro and fixes the build but there are still some errors:

```
$ result/bin/gnome-pomodoro 

** (.gnome-pomodoro-wrapped:23739): WARNING **: gnome-desktop-module.vala:614: Error loading extension: Error: Schema org.gnome.pomodoro.preferences could not be found for extension pomodoro@arun.codito.in. Please check your installation.
TypeError: settings is null
Error: Schema org.gnome.pomodoro.state could not be found for extension pomodoro@arun.codito.in. Please check your installation.
Gio.IOErrorEnum: Für die Schnittstelle org.gnome.Pomodoro.Extension auf /org/gnome/Pomodoro/Extension wurde bereits ein Objekt exportiert
^C
```

Any ideas?
cc: @DamienCassou @lethalman

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8243
base-commit: e7c2a58250dfbbfae574ac2d2c04e761174b6fda
