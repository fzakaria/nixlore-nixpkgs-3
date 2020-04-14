From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install/nixos-rebuild fails with "Out of memory" on systems with 512MB RAM
Date: Tue, 14 Apr 2020 00:12:30 +0000
Message-ID: <85148.c613157545@nixpkgs.nixlore.dev>
In-Reply-To: <85148@nixpkgs.nixlore.dev>
References: <85148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85148#issuecomment-613157545
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed description. I agree we should have some documentation on the minimum system requirements for evaluating a normal NixOS config.

However there are ways around this. You can actually install NixOS without running a rebuild on the target.

- Boot the NixOS ISO or [kexec a NixOS netboot image](https://github.com/cleverca22/nix-tests/tree/master/kexec)
- Set up ssh access
- Do partitioning, formatting and mounting
- On another NixOS computer: 
  - `ssh root@target "nixos-generate-config --root /mnt --show-hardware-config" > ./hardware-configuration.nix`
  - Write a configuration for the new machine in `./configuration.nix` and make sure it imports `./hardware-configuration.nix`
  - `nixos-rebuild build -I nixos-config=./configuration.nix`
  - `nix-store --export $(nix-store -qR result) | ssh root@target "nix-store --import --store /mnt"`
  - `ssh root@target "nixos-install --system $(readlink result)"`
- reboot the target machine
- profit

Future rebuilds can be done with `nixos-rebuild switch --target-host root@target --build-host localhost -I nixos-config=./configuration`.
