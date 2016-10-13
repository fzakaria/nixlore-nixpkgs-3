From: "djvdorp" <djvdorp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Exec format error when trying to switch NixOS (16.09) architecture
Date: Thu, 13 Oct 2016 08:02:50 +0000
Message-ID: <19471.c253442846@nixpkgs.nixlore.dev>
In-Reply-To: <19471@nixpkgs.nixlore.dev>
References: <19471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19471#issuecomment-253442846
X-GitHub-Login: djvdorp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keeping track of useful information from today's NixOS IRC channel below:
```
<ikwildrpepper> djvdorp: nixos-rebuild boot, and then rebooting into the new configuration didn't work?
<djvdorp> ikwildrpepper: no, unfortunately not, I updated the issue with what you suggested + what the outcome was, but comes down to (what seems to be) the same error
<ikwildrpepper> djvdorp: what does this command return? echo "builtins.currentSystem" | nix-instantiate --eval-only -
<djvdorp> ikwildrpepper: will let you know right away when I get access to that computer again, don't have it near me now unfortunately :(
<ronny> djvdorp: i fear that the build process tries to use the new system (that can not run) for the system build
<ronny> djvdorp: i think a workaround is needed where you pull a 64 bit kernel into a 32 bit system, but i have absolutely no idea how to do that
<djvdorp> ronny: that is also the feeling I was getting, but I have no idea on how to pull a 64 bit kernel into my 32 bit system first as well, tried finding that out last night but did not succeed
<ronny> djvdorp: i wonder if you could just set boot.kernelPackages to an imported 64 bit kernel
<djvdorp> ronny: https://nixos.org/nixos/manual/#sec-kernel-config seems to insinuate we can, maybe "boot.kernelPackages = pkgs.linuxPackages_4_4.kernel.x86_64-linux;" would do so? I guess it is currently (implicitly) set to "boot.kernelPackages = pkgs.linuxPackages_4_4.kernel.i686-linux;"
<ronny> djvdorp: good find, please try that and see if you can make a i686 system with a 64 bit kernel
<djvdorp> ronny: that would be just doing that change, and reverting back to "nixpkgs.system = "i686-linux";", then nixos-rebuild boot, reboot, and after that trying to change nixpkgs.system to x86_64-linux again?
<ronny> djvdorp: correct
<ikwildrpepper> djvdorp: an alternative would be to just do nixos-install via a 64 bit ISO
<ikwildrpepper> although, I am not sure if that keeps the previous grub entries
<djvdorp> ikwildrpepper: that is absolutely true, but my curiosity is getting the better part of me and I am now mostly curious if it is possible so I can try to document it for others
<ikwildrpepper> djvdorp: :)
<djvdorp> ikwildrpepper: previous grub entries and such are not really a problem, since this computer is mainly my hobby machine to try out new distro's and software and solving these kind of puzzles :)
<djvdorp> ikwildrpepper: thanks to the power of NixOS and my config on github, it will be pretty trivial to do a complete re-install and get back the same system config :)
```
