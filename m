From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5: cannot modify screen, kscreen is missing
Date: Tue, 24 Nov 2015 12:36:18 +0000
Message-ID: <11244.c159255381@nixpkgs.nixlore.dev>
In-Reply-To: <11244@nixpkgs.nixlore.dev>
References: <11244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11244#issuecomment-159255381
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have 

```
services.xserver.desktopManager.kde5.enable = true;
```

and 

```
    kde5.okular
    kde5.plasma-workspace
    kde5.plasma-desktop
    kde5.kate
```

in systemPackages.

In `all-packages.nix` is specified that

```
  plasma54 = recurseIntoAttrs (import ../desktops/plasma-5.4 { inherit pkgs; });
  plasma55 = recurseIntoAttrs (import ../desktops/plasma-5.5 { inherit pkgs; });
  plasma5_stable = plasma54;
  plasma5_latest = plasma55;

  kde5 = kf5_stable // plasma5_stable // kdeApps_stable;
```

and in the module kde5.nix

```
  kf5 = pkgs.kf5_stable;
  plasma5 = pkgs.plasma5_stable;
  kdeApps = pkgs.kdeApps_stable;
```

so the answer to your question in `plasma5_stable` :-)
