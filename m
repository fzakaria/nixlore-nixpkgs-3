From: "D01B0EB" <D01B0EB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't run second Xorg session: Error compiling keymap (server-1)
Date: Fri, 24 Jun 2016 10:49:31 +0000
Message-ID: <16472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16472
X-GitHub-Login: D01B0EB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I need run second Xorg session to get ability to create second X2GO session.

I had copy working Xorg command line and change some chunks to create second session:

```
current Xorg: /nix/store/aq9qjhbyvnm7bch7hw9igv4z57jkwlgk-xorg-server-1.17.4/bin/X -terminate -config /nix/store/j5h7l166kalm3dxp7q64l1dcyikg54c3-xserver.conf -xkbdir /nix/store/zbsigzawcx2j5aq9i5x5sfv7vwb7mw0b-xkeyboard-config-2.16/etc/X11/xkb :0 vt7 -logfile /var/log/X.0.log -nolisten tcp -auth /var/run/slim.auth
second Xorg:  /nix/store/aq9qjhbyvnm7bch7hw9igv4z57jkwlgk-xorg-server-1.17.4/bin/X -terminate -config /nix/store/j5h7l166kalm3dxp7q64l1dcyikg54c3-xserver.conf -xkbdir /nix/store/zbsigzawcx2j5aq9i5x5sfv7vwb7mw0b-xkeyboard-config-2.16/etc/X11/xkb :1 vt8 -logfile /var/log/X.1.log -nolisten tcp -auth /var/run/slim.auth
```

Then I had run the command as root:

```
[3513722.588] (II) intel(0): switch to mode 1366x768@60.0 on LVDS1 using pipe 1, position (0, 0), rotation normal, reflection none
[3513722.589] (II) intel(0): Setting screen physical size to 361 x 203
[3513722.678] (EE) Error compiling keymap (server-1)
[3513722.678] (EE) XKB: Couldn't compile keymap
[3513722.678] (EE) XKB: Failed to load keymap. Loading default keymap instead.
[3513722.685] (EE) Error compiling keymap (server-1)
[3513722.685] (EE) XKB: Couldn't compile keymap
[3513722.685] XKB: Failed to compile keymap
[3513722.685] Keyboard initialization failed. This could be a missing or incorrect setup of xkeyboard-config.
[3513722.685] (EE) 
Fatal server error:
[3513722.685] (EE) Failed to activate core devices.(EE) 
[3513722.685] (EE) 
Please consult the The X.Org Foundation support 
     at http://wiki.x.org
 for help. 
[3513722.685] (EE) Please also check the log file at ".local/share/xorg/Xorg.1.log" for additional information.
[3513722.685] (EE) 
[3513722.685] (II) AIGLX: Suspending AIGLX clients for VT switch
[3513722.764] (EE) Server terminated with error (1). Closing log file.
```
### Steps to reproduce

Run command to create second Xorg session like above.
## Technical details
- System: 16.03.923.9e959ce (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.03.923.9e959ce"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16472
