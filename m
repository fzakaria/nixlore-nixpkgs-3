From: "jpdoyle" <jpdoyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Teensyduino: "processing/app/Base.class" wrong size, unsupported Arduino version. Does not match Arduino 1.8.2
Date: Thu, 28 Dec 2017 21:28:14 +0000
Message-ID: <33147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33147
X-GitHub-Login: jpdoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `teensyduino` package currently will indefinitely hang when trying to install. By spinning up a VNC connection to the xvfb server the installer works in, I discovered that it is failing because "processing/app/Base.class" is determined to be the wrong size. I suspect this is due to binary patching in the `arduino` package.

### Steps to reproduce

- run `nix-shell -p teensyduino` or another nix command that installs `teensyduino`
- Once it reaches `Waiting for Teensyduino to install (about 1 minute)...`, run `nix-shell -p x11vnc -p tightvnc --command "x11vnc -display :99 -localhost >/dev/null 2>&1 & (sleep 1s; vncviewer :0)"` to observe the teensy installer's X session.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.70, NixOS, 17.09.2430.ed3b1bc8448 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2430.ed3b1bc8448"`
 - channels(joe): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33147
