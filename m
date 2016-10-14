From: "djvdorp" <djvdorp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Exec format error when trying to switch NixOS (16.09) architecture
Date: Fri, 14 Oct 2016 07:16:37 +0000
Message-ID: <19471.c253726973@nixpkgs.nixlore.dev>
In-Reply-To: <19471@nixpkgs.nixlore.dev>
References: <19471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19471#issuecomment-253726973
X-GitHub-Login: djvdorp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat thanks again, I have just successfully made the switch from `i686-linux` to `x86_64-linux` by following these steps:
1. Download `nixos-minimal-16.09.741.354fd37-x86_64-linux.iso` and then `dd` it to my usb drive
2. Reboot system from usb drive, ensure `configuration.nix` now says `nixpkgs.system = "x86_64-linux";` instead of `nixpkgs.system = "i686-linux";`
3. Mount the root file system under `/mnt`
4. Make sure internet works, either wireless or wifi
5. Run `nixos-install`, set the root password, `reboot`
6. System reboots into working `x86_64` kernel while keeping the previous grub entries untouched (also homedir and such are untouched), great success!

cc @rbvermaa @RonnyPfannschmidt
