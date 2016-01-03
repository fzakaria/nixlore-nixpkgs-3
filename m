From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sushi fails to run
Date: Sun, 03 Jan 2016 14:38:08 +0000
Message-ID: <12106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12106
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my `configuration.nix` file, I have
```
environment.gnome3.packageSet = pkgs.gnome3_18;
```
and
```
desktopManager.gnome3.enable = true;
```
Sushi now fails to run:
```
~/g/configuration.nix (master) $ sushi 
Gjs-Message: JS LOG: Register mimetype image/x-gdkpixdata
...
snipped a load more "JS LOG: Register mimetype <x>" logs
...
Gjs-Message: JS LOG: Register mimetype text/plain

(sushi-start:2648): Gjs-WARNING **: JS ERROR: Error: Requiring ClutterGdk, version none: Typelib file for namespace 'ClutterGdk' (any version) not found
@/nix/store/v2nqn2rkx5znkilb86jk7i2ihr357d8d-sushi-3.18.0/share/sushi/js/ui/mainWindow.js:27
@/nix/store/v2nqn2rkx5znkilb86jk7i2ihr357d8d-sushi-3.18.0/share/sushi/js/ui/application.js:32
@/nix/store/v2nqn2rkx5znkilb86jk7i2ihr357d8d-sushi-3.18.0/share/sushi/js/ui/main.js:29
@main.c:1


** (sushi-start:2648): ERROR **: Failed to load main javascript: JS_EvaluateScript() failed
fish: “sushi” terminated by signal SIGTRAP (Trace or breakpoint trap)
```
```
$ nixos-version 
16.03pre73316.93d8671 (Emu)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12106
