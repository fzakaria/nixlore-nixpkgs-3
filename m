From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Sun, 10 Feb 2019 07:07:05 +0000
Message-ID: <42838.rc255325802@nixpkgs.nixlore.dev>
In-Reply-To: <42838.patch.3bb7b3f02e88@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev> <42838.patch.3bb7b3f02e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#discussion_r255325802
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel_config.nix b/nixos/modules/system/boot/kernel_config.nix
> @@ -0,0 +1,137 @@
> [...]
> +        to an intermediate string that can be parsed by generate-config.pl to
> +        answer the kernel `make defconfig`.
> +      '';
> +    };
> +
> +    settings = mkOption {
> +      type = types.attrsOf kernelItem;
> +      example = literalExample '' with lib.kernel; {

@teto Note that `with lib.kernel;` is oversimplification. There is no, top-level `kernel` attribute in `lib`.
What is really wanted here, is like
```
  with import ../../../../lib/kernel.nix { inherit (stdenv) lib; inherit version; };
```
Maybe make kernel lib an attribute in `linuxPackages`? My usecase is this (self-contained NixOS config):
```
{ pkgs, lib, ... }: {
  boot.kernelPackages = pkgs.linuxPackages_latest.extend (lib.const (ksuper: {
    kernel =
      with import <nixpkgs/lib/kernel.nix> { inherit lib; version = ksuper.kernel.version; };
      ksuper.kernel.override {
        structuredExtraConfig.SND = no;
      };
  }));
  boot.loader.grub.device = "/nodev";
  fileSystems."/".device = "/nodev";
}
```
And I imagine it like this;
```
{ pkgs, lib, ... }: {
  boot.kernelPackages = pkgs.linuxPackages_latest.extend (lib.const (ksuper: {
    kernel =
      with ksuper.lib; # or even ksuper.kernel.lib
      ksuper.kernel.override {
        structuredExtraConfig.SND = no;
      };
  }));
}
```
