From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] desktop manager service: fix and improve default error
Date: Sun, 31 Jan 2016 21:01:59 +0000
Message-ID: <12734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12734
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the error if the wrong default desktop was chosen would be:

```
/nixpkgs-channels/lib/modules.nix:282:11:
Default desktop manager ($(defaultDM)) not found.
```

which has the string interpolation done incorrectly. Now that is fixed
and it is more user-friendly as:

```
/nixpkgs-channels/lib/modules.nix:282:11:
Default desktop manager (gnome) not found.
Probably you want to change
  services.xserver.desktopManager.default = "gnome";
to one of
  services.xserver.desktopManager.default = "gnome3";
  services.xserver.desktopManager.default = "none";
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12734
base-commit: 698b14c1c9843e7e5b6e0e5c50baac060694f8bc
