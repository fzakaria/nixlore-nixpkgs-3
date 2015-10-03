From: "dtulig" <dtulig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sddm: fails to start with xauth error
Date: Sat, 03 Oct 2015 19:26:23 +0000
Message-ID: <10211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10211
X-GitHub-Login: dtulig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDDM will fail to start when built with a recent unstable channel (https://github.com/NixOS/nixpkgs-channels/commit/e916273209560b302ab231606babf5ce1c481f08).

X starts up and outputs this error message:

```
systemd[1]: Starting X11 Server...
systemd[1]: Started X11 Server.
sddm[582]: Initializing...
sddm[582]: Starting...
sddm[582]: Adding new display 0 on vt 1 ...
sddm[582]: Adding cookie to "/var/run/sddm/:0"
display-manager-start[582]: sh: /usr/bin/xauth: No such file or directory
sddm[582]: Display server starting...
sddm[582]: Running: /usr/bin/X :0 -auth /var/run/sddm/:0 -nolisten tcp -background none -noreset vt1
sddm[582]: Failed to start display server process
```

Reverting https://github.com/NixOS/nixpkgs-channels/commit/60fc0af74ad9e4c241f27ef41e5e1a4e45c57e14 resolves the issue and allows SDDM to start again.

My leading theory is that sddm is ignoring `/etc/sddm.conf`. That file is present and has the proper paths and settings, including for xauth.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10211
