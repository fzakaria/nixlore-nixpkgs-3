From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trying to package Manager.io
Date: Sat, 04 Dec 2021 08:33:54 +0000
Message-ID: <30926.c985991478@nixpkgs.nixlore.dev>
In-Reply-To: <30926@nixpkgs.nixlore.dev>
References: <30926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30926#issuecomment-985991478
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manager.io is now an app image.

I've followed the nixpkgs manual to wrap it.

```nix
  manager = self.appimageTools.wrapType2 {
    name = "manager";
    src = self.fetchurl {
      url = "https://github.com/Manager-io/Manager.AppImage/releases/download/21.11.58/Manager-x64.AppImage";
      sha256 = "17vxy69ifdxdm2ylfhc3vqmlya4szjszg4kb539kp1mj147mmxr2";
    };
    extraPkgs = pkgs: with pkgs; [ icu webkit2-sharp webkitgtk ];
  };
```

This gives us an executable that doesn't complain but produces a blank screen.

```
»» /nix/store/l0ld2xkizlirb2bv13xwb3p9xr8lcddz-manager/bin
 ♜ ./manager                                                                                                 pts/4 19:32:36
Gtk-Message: 19:32:38.093: Failed to load module "window-decorations-gtk-module"
Gtk-Message: 19:32:38.094: Failed to load module "colorreload-gtk-module"
Gtk-Message: 19:32:38.330: Failed to load module "window-decorations-gtk-module"
Gtk-Message: 19:32:38.330: Failed to load module "colorreload-gtk-module"
```

Not sure what's missing here.
