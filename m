From: "Th0rgal" <Th0rgal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: howdy Windows Hello face recognition on linux
Date: Fri, 27 Nov 2020 07:22:43 +0000
Message-ID: <76928.c734687106@nixpkgs.nixlore.dev>
In-Reply-To: <76928@nixpkgs.nixlore.dev>
References: <76928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76928#issuecomment-734687106
X-GitHub-Login: Th0rgal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @Th0rgal! I have a Thinkpad p14s (on Intel chip) and Nixos unstable.

Alright so first you need this modules' folder:
https://github.com/Th0rgal/horus-nix-system/tree/master/modules

Then this packages' folder:
https://github.com/Th0rgal/horus-nix-system/tree/master/packages

This overlay's folder:
https://github.com/Th0rgal/horus-nix-system/tree/master/overlays

Then you'll have to enable them:
```nix
  services = {

    ir-toggle.enable = true;
    howdy = {
      enable = true;
      device = "/dev/video0";
    };

  }
```

/dev/video0 might not be right camera (I'm using /dev/video2 so it uses the ir camera). By the way depending on what camera you use and what hardware is available, you might not need ir_toggle.

Thanks a lot, @LEXUGE!
