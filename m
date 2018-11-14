From: "ryanfitzsimon" <ryanfitzsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use nvidia_x11 from different channel on 1809
Date: Wed, 14 Nov 2018 13:12:14 +0000
Message-ID: <49139.c438656790@nixpkgs.nixlore.dev>
In-Reply-To: <49139@nixpkgs.nixlore.dev>
References: <49139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49139#issuecomment-438656790
X-GitHub-Login: ryanfitzsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're still trying to figure this out, adding the following to configuration.nix should work.
```nix
{
  disabledModules = [
    "hardware/video/nvidia.nix"
  ];

  imports = [
    <nixos-unstable/nixos/modules/hardware/video/nvidia.nix>
  ];

  overlays = [
    (self: super:
    {
      linuxPackages_latest = super.linuxPackages_latest.extend (linuxSelf: linuxSuper:
      let
        generic = args: linuxSelf.callPackage (import <nixos-unstable/pkgs/os-specific/linux/nvidia-x11/generic.nix> args) { };
      in
      {
        nvidiaPackages.stable = generic {
          version = "410.73";
          sha256_64bit = "07pzq8rvbsx3v8rgz98amyw0k1mn5mkygpd1q5gfn6r0h7vrrg5y";
          settingsSha256 = "19xc10b0c074wb9fv9n04dvmi8hrwl6srvvyrjfyj92gch49x6hw";
          persistencedSha256 = "0vhr7pysv4vk7v96yima0i9zsvvgxaxihjzxlfifpsdki57n2jz7";
        };
      });
    })
  ];
}
```
The `nvidia-x11` package includes a reference to the kernel, so it's not possible to use the package from unstable without using its kernel version too. The above configuration gets around this by calling the generic Nvidia function itself.

If you have `boot.kernelPackages` set to `linuxPackages_latest` like me, just replace all the occurrences to match.

Of course, you'll have to be subscribed to `nixos-unstable` for all this to work.
```bash
$ sudo nix-channel --list 
nixos https://nixos.org/channels/nixos-18.09
nixos-unstable https://nixos.org/channels/nixos-unstable
```
Let me know if I've made any typos so I can fix them. Also, if anyone has a more elegant way to acheive this (#49703 is looking promising!) I'd love to hear it.
