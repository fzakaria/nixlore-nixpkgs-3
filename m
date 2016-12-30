From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing /run/opengl-driver/lib/dri/vboxvideo_dri.so
Date: Fri, 30 Dec 2016 20:35:23 +0000
Message-ID: <5051.c269818963@nixpkgs.nixlore.dev>
In-Reply-To: <5051@nixpkgs.nixlore.dev>
References: <5051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5051#issuecomment-269818963
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@husnoo OpenGL hardware acceleration has never worked as mentioned above. 

In trying to understand how everything fits together I've managed to get the `vboxvideo_dri.so` file to show up in my `/run/opengl-driver/lib/dri` folder using 

```nix
{ pkgs
, config
, ...
}:

let
  makeVideoDrivers = p: p.buildEnv {
    name = "mesa+vbox+txc-${p.mesa_drivers.version}";
    paths =
      [ p.linuxPackages.virtualboxGuestAdditions # for the DRI driver
        # p.mesa_drivers # (replaces this)
        p.mesa_drivers.out # mainly for libGL (maybe this needs to be modified?)
        (if config.hardware.opengl.s3tcSupport then p.libtxc_dxtn else p.libtxc_dxtn_s2tc)
      ];
  };
in
{
  hardware = {
    opengl = {
      enable = true;
      extraPackages = [pkgs.linuxPackages.virtualboxGuestAdditions];
    };
  };
}
```

but I haven't yet clarified for myself what the relationship (if any) between the `vboxvideo_dri.so` and `VBoxOGL.so` / `libGL.so.1` is (which you mentioned in https://github.com/NixOS/nixpkgs/issues/18457#issuecomment-268750395) so I may well be grasping at straws.
