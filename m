From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can not rotate screen
Date: Sat, 16 May 2020 22:28:20 +0000
Message-ID: <87989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87989
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have two monitors of which one of them I want to rotate counterclockwise, but I am unable to do so.

**To Reproduce**
First I tried to just rotate using plasma's settings which didn't do anything.
Then I tried to rotate using xrandr:
```console
$ xrandr --output HDMI-A-0 --rotate left
xrandr: output HDMI-A-0 cannot use rotation "left" reflection "none"
```
So then I tried to use the `services.xserver.xrandrHeads ` option in my nixos configuration:
```nix
services.xserver.xrandrHeads = [
   { monitorConfig = ''Option "Rotate" "normal"''; output = "DisplayPort-2"; }
   { monitorConfig = ''Option "Rotate" "left"''; output = "HDMI-A-0"; }
];
```
But this stopped the xserver from even starting.

**Expected behavior**
I expected that I could easily rotate my screen using my display manager's settings, but no matter which one I tried to rotate as long as I didn't use `normal` it would fail.

**Additional context**
```console
$ xrandr --version
xrandr program version       1.5.0
Server reports RandR version 1.6
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.39, NixOS, 20.03.1822.5adf2a6c116 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1822.5adf2a6c116"`
 - channels(kaine): `"home-manager-20.03, nixpkgs-unstable-20.09pre225085.cfe68f2b68b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87989
