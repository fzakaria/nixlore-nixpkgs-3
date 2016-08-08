From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: terminal-server looks interesting
Date: Mon, 08 Aug 2016 21:39:32 +0000
Message-ID: <17602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17602
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The module `<nixpkgs/nixos/modules/services/x11/terminal-server.nix>` looks highly interesting but I'm unable to get it to work.
### Steps to reproduce

Follow this guide: http://nixer.ghost.io/nixos-in-the-cloud/
### Unexpected results
1. Need to rename `pkgs.xorgserver.out` to `pkgs.xorg.xorgserver.out`.
2. `x11vnc` can't access su. The `sed` script on `x11vnc/ssltools.h` needs updating but I couldn't get it right. Workaround was to `source ${config.system.build.setEnvironment}` in the `ExecStart` script
3. The display manager which is started looks extremely basic, doesn't seem to be kdm.
4. The setting of `services.xserver.displayManager.kdm.enable` should use `mkDefault` I think.
5. I wasn't able to get x11vnc to actually start XFCE, but I could run `DISPLAY=:20 xterm` from ssh and then launch `xfce-session`.
6. After some sleep interval, the service would report "XDM: too many retransmissions", and exit.
7. If connecting to x11vnc over a websocket using noVNC, a browser-accepted ssl cert needs to be used. I wasn't sure how to specify it, but it should be an option for the service.
## Technical details
- System: NixOS: 16.09.git.20f009d (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09.git.20f009dM"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17602
