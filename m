From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trying to package Manager.io
Date: Sat, 04 Dec 2021 08:43:27 +0000
Message-ID: <30926.c985992546@nixpkgs.nixlore.dev>
In-Reply-To: <30926@nixpkgs.nixlore.dev>
References: <30926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30926#issuecomment-985992546
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shooting in the dark, but still no luck:

```nix
  manager = self.appimageTools.wrapType2 {
    name = "manager";
    src = self.fetchurl {
      url = "https://github.com/Manager-io/Manager.AppImage/releases/download/21.11.58/Manager-x64.AppImage";
      sha256 = "17vxy69ifdxdm2ylfhc3vqmlya4szjszg4kb539kp1mj147mmxr2";
    };
    extraPkgs = pkgs: with pkgs; [ icu webkit2-sharp webkitgtk gtk-sharp-3_0 gtk3 mono ];
  };
```
