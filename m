From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change virtualization-options for nixos-rebuild build-vm
Date: Thu, 12 Jan 2023 12:45:23 +0000
Message-ID: <59219.c1380285728@nixpkgs.nixlore.dev>
In-Reply-To: <59219@nixpkgs.nixlore.dev>
References: <59219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59219#issuecomment-1380285728
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These options didn't exist when https://github.com/NixOS/nixpkgs/issues/59219#issuecomment-774711048 was written, but I'd say the way to do this now (which also doesn't mess with your non-vm builds of the system) is via `virtualisation.vmVariant`(`WithBootLoader`). E.g.:
```nix
{ virtualisation.vmVariant.virtualisation.cores = 5;
  # and/or
  virtualisation.vmVariantWithBootLoader.virtualisation.cores = 5;
```
You can also read the VM version(s) of the configuration via `config.virtualisation.vmVariant`. E.g.:
```nix
{ virtualisation.vmVariant.boot.resumeDevice = lib.mkIf config.virtualisation.vmVariant.virtualisation.useDefaultFilesystems (lib.mkVMOverride "");
```

It's a bit verbose and you may have to repeat everything for `vmVariant` and `vmVariantWithBootLoader`, but it works.
