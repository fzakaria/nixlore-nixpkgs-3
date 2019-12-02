From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pantheon fix GNOME_SESSION_DEBUG conflict
Date: Mon, 02 Dec 2019 16:28:10 +0000
Message-ID: <74838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74838
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When session debugging was enabled in GNOME but not in Pantheon
```nix
{
  services.xserver = {
    desktopManager.pantheon = {
      enable = true;
    };
    desktopManager.gnome3 = {
      enable = true;
      debug = true;
    };
  };
}
```
it caused a conflict:

	error: The option `environment.sessionVariables.GNOME_SESSION_DEBUG' has conflicting definitions, in `<nixpkgs/nixos/modules/services/x11/desktop-managers/pantheon.nix>' and `<nixpkgs/nixos/modules/services/x11/desktop-managers/gnome3.nix>'.

Note that this still does not allow parallel installation of both environments due to the conflict of `NIX_GSETTINGS_OVERRIDES_DIR` but there is not much we can do about that without https://github.com/NixOS/nixpkgs/issues/54150.

cc @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74838
base-commit: 9974c079152df7551896ab477524230278ee1b3f
