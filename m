From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Adds AArch64 UEFI installer support. (Work towards SBBR and EBBR support)
Date: Thu, 13 Dec 2018 02:58:54 +0000
Message-ID: <51397.rc241258576@nixpkgs.nixlore.dev>
In-Reply-To: <51397.rc241220319@nixpkgs.nixlore.dev>
References: <51397@nixpkgs.nixlore.dev> <51397.rc241220319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51397#discussion_r241258576
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -344,12 +344,30 @@ let
> [...]
> +      "x86_64"
> +    else if pkgs.stdenv.isAarch64 then
> +      "arm64"
> +    else
> +      throw "Unsupported architecture";
> +
> +  # Syslinux (and isolinux) only supports x86-based architectures.
> +  isx86Compatible = pkgs.stdenv.isi686 || pkgs.stdenv.isx86_64;

The issue here is that efi_uga isn't built. Removing the newly added `if`.

```
Adding additional modules:
 - efi_uga
/nix/store/d07hfl9whmwjhj4pnajk1yz0fnr51j91-grub-2.02/bin/grub-mkimage: error: cannot open `/nix/store/d07hfl9whmwjhj4pnajk1yz0fnr51j91-grub-2.02/lib/grub/arm64-efi/efi_uga.mod': No such file or directory.
builder for '/nix/store/vhwh044bcn4fp1f7hs5hpiixw6m0vhdy-efi-directory.drv' failed with exit code 1
cannot build derivation '/nix/store/17vd0jkmdh7aq3fbdvkcarqc5nm63whh-nixos-19.03.git.ad27b06-aarch64-linux.iso.drv': 1
dependencies couldn't be built
error: build of '/nix/store/17vd0jkmdh7aq3fbdvkcarqc5nm63whh-nixos-19.03.git.ad27b06-aarch64-linux.iso.drv' failed
```

So it's not an issue of attempting to load `efi_uga`, but more of an issue where since it doesn't exist, `grub-mkimage` gets mad. I am not putting the other modules in similar conditionals to ensure they exist. If they don't then something is up with the grub build; either grub was updated and a module was removed (which may need manual intervention) or the build was broken.

Do note that the iso is not at all using the plumbing used when using the nixos configuration. So anything using `nixos-rebuild switch` is not relevant here :/.
