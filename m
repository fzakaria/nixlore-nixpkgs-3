From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy nvidia driver 340 fails to compile with recent linux kernel 5.4
Date: Fri, 27 Mar 2020 21:31:22 +0000
Message-ID: <83492.c605323758@nixpkgs.nixlore.dev>
In-Reply-To: <83492@nixpkgs.nixlore.dev>
References: <83492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83492#issuecomment-605323758
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I tried it before. It is installing as normal but sadly, if I reboot, the 3d nvidia is failed. `glxinfo` shows me no nvidia device. If I am on stable channel, everything is fine, but as soon as I go to 20.03 channel, its failing, if I am using explicitly 4.19 linux kernel or got nvidia driver 340.108 installed.

I got successfuly nvidia driver 340.108 installed by using the following in `configuration.nix`, but still not recognized after reboot.
```
    nixpkgs.config = {
      allowUnfree = true;
      packageOverrides = super: let self = super.pkgs; in {
        linuxPackages = super.linuxPackages.extend (linuxSelf: linuxSuper: 
        let
          generic = args: linuxSelf.callPackage (import <nixos/pkgs/os-specific/linux/nvidia-x11/generic.nix> args) { };
        in {
          nvidiaPackages = linuxSuper.nvidiaPackages // {
            legacy_340 = generic {
              version = "340.108";
              sha256_32bit = "1jkwa1phf0x4sgw8pvr9d6krmmr3wkgwyygrxhdazwyr2bbalci0";
              sha256_64bit = "06xp6c0sa7v1b82gf0pq0i5p0vdhmm3v964v0ypw36y0nzqx8wf6";
              settingsSha256 = "1zf0fy9jj6ipm5vk153swpixqm75iricmx7x49pmr97kzyczaxa7";
              persistencedSha256 = "0v225jkiqk9rma6whxs1a4fyr4haa75bvi52ss3vsyn62zzl24na";
              useGLVND = false;

              patches = [ <nixos/pkgs/os-specific/linux/nvidia-x11/vm_operations_struct-fault.patch> ];
            };
          };
        });
      };
    };
```
PS: settingsSha256  and persistencedSha256 was randomly inserted by myself, but installation did not complain.
