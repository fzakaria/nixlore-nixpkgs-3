From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/refind: init
Date: Thu, 02 May 2019 22:43:19 +0000
Message-ID: <58121.rc280621403@nixpkgs.nixlore.dev>
In-Reply-To: <58121.rc278112892@nixpkgs.nixlore.dev>
References: <58121@nixpkgs.nixlore.dev> <58121.rc278112892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58121#discussion_r280621403
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/refind/refind.nix b/nixos/modules/system/boot/loader/refind/refind.nix
> @@ -0,0 +1,77 @@
> [...]
> +      default = null;
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = (config.boot.kernelPackages.kernel.features or { efiBootStub = true; }) ? efiBootStub;

Oh, you seem to have taken this assertion from https://github.com/NixOS/nixpkgs/blob/ea97fe2ce4ef94215a2c51dd220e0c7dd35e6b43/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix#L94

But that assertion is wrong, because
```nix
{ efiBootStub = false; } ? efiBootStub == true
```

Because the `?` operator only checks *whether* the left hand side has or doesn't have an attribute, it doesn't return its value.

Compare it to this, which does return the value:
```nix
{ efiBootStub = false; }.efiBootStub == false
```

So for this particular case, you need
```nix
{
  assertion = config.boot.kernelPackages.kernel.features.efiBootStub or true;
  message = "...";
}
```

Which means "The `efiBootStub` value must be true, but if it doesn't exist that's fine too" (the default is `true`, see https://github.com/NixOS/nixpkgs/blob/ea97fe2ce4ef94215a2c51dd220e0c7dd35e6b43/pkgs/os-specific/linux/kernel/generic.nix#L66)
