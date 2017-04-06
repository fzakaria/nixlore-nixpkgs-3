From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TigerVNC not working with i3
Date: Thu, 06 Apr 2017 21:36:00 +0000
Message-ID: <24690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24690
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I opened an issue in `i3` here: https://github.com/i3/i3/issues/2729

Trying to start a VNC session i3 complains, saying `04/06/2017 04:20:22 PM - [libi3] ERROR: Could not create graphical context. Error code: 9. Please report this bug.` Working fine in Arch Linux.

### Steps to reproduce
```
nix-env -iA nixos.tigervnc
cat > ~/.vnc/xstartup <<EOF
#!/bin/sh
exec i3
EOF
chmod +x ~/.vnc/xstartup
vncserver
```
Then observe the VNC log which should be full of the aforementioned errors.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
> nixos-version                   
17.03.899.c87abfae79 (Gorilla)
> nix-env --version     
nix-env (Nix) 1.11.8
> nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03.899.c87abfae79"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24690
