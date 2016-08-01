From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE task switchers broken
Date: Mon, 01 Aug 2016 20:01:26 +0000
Message-ID: <17432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17432
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I recently updated from `nixos-unstable` @ 125ffff0 to `nixos-unstable` @ d4580297.  After doing so, alt-tab window switching in KDE stopped working.  On one of my machines, the "fancy" switchers (flip switch and cover switch) still work; on my other machine, none of them works.  (These machines have dif't graphics cards & drivers; I'm not sure the "fancy" switchers ever worked on the machine they're not working on now.)

when run `systemsettings5` and hit the preview button for the "grid" task switcher in system settings, I see this on stdout:

```
"file:///run/current-system/sw/share/kwin/tabbox/present_windows/contents/ui/main.qml:21 module \"QtQuick.Layouts\" is not installed\n"
QQmlComponent: Component is not ready
```

I don't see anything of note in `journalctl --user -f` when actually invoking the task-switcher with alt-tab, though.

cc @ttuegel and @vandenoever, authors of most of these suspicious commits:

```
$ git log -G qtquick -i 125ffff0..d4580297 --oneline
512212db kde5.frameworks: unwrap all frameworks
949277ed kde5.startkde: append extra PATH elements; set Qt search paths
422ee37e kde5.applications: 16.04.2 -> 16.04.3
103ae011 zoom-us: init at 2.0.52458.0531 (#15607)
05b3749b dropbox: don't use bundled Qt libraries
b3e27962 bomi: fix compilation, move to new Qt
3d0e582b qtwebengine init at 5.6.1-1
af62c612 qt56: 5.6.1 -> 5.6.1-1
```
## Technical details
- System: `16.09.git.51a3364 (Flounder)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `16.09pre78848.9549257`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17432
