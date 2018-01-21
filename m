From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdm doesn't show a session chooser
Date: Sun, 21 Jan 2018 13:01:44 +0000
Message-ID: <34101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34101
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce
In the NixOS configuration.nix enable two desktops and gdm, e.g.
```nix
    desktopManager = {
      gnome3.enable = true;
      xterm.enable = true;
      plasma5.enable = false;
    };

    displayManager = {
      gdm.enable = true;
      gdm.wayland = false; #not sure if this is important but I don't use wayland
    };
  };
```

Boot the system to gdm and note that there is not way of choosing the session. 
I'd expect there to be a button that allows to choose the session used for the next login.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.14, NixOS, 17.09.2823.fd0abdcebc1 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-unstable-18.03pre125750.a6dca042722, nixos-17.09.2823.fd0abdcebc1"`
 - channels(steveej): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34101
