From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nm-applet failed to show notification
Date: Tue, 22 May 2018 16:25:44 +0000
Message-ID: <40926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40926
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On a machine which has XFCE installed, running `nm-applet`, including on i3 works fine.
But on a machine which only has i3, running `nm-applet` gives me:

```
(nm-applet:14035): libnotify-WARNING **: Failed to connect to proxy

(nm-applet:14035): nm-applet-WARNING **: Failed to show notification: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Notifications was not provided by any .service files
```

and doesn't show any icon in the tray.

### Steps to reproduce

I used

```
networking.networkmanager.enable = true;
environment.systemPackages = [ pkgs.networkmanagerapplet ];
users.extraUsers.theo.extraGroupes = [ "networkmanager" ];
```

The answer [here](https://unix.stackexchange.com/questions/104364/networkmanager-applet-after-click-on-network-no-window-or-error/282489#282489) hints that this could be a problem of missing dependencies...

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.34, NixOS, 18.03.132021.c0c5571ec1a (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(theo): `"nixpkgs-17.03pre95548.8ef3eae"`
 - channels(root): `"nixos-18.03.132021.c0c5571ec1a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40926
