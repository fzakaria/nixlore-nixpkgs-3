From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/refind: init
Date: Wed, 24 Apr 2019 13:03:37 +0000
Message-ID: <58121.rc278112892@nixpkgs.nixlore.dev>
In-Reply-To: <58121.patch.8628a0ecc318@nixpkgs.nixlore.dev>
References: <58121@nixpkgs.nixlore.dev> <58121.patch.8628a0ecc318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58121#discussion_r278112892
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

This assertion only checks *whether* `features` has an attribute `efiBootStub`, but doesn't assert its value being false. You probably want `! config.boot.kernelPackages.kernel.features.efiBootStub or true` instead, which means the `efiBootStub` feature should be off, with a default value of it being true (so the assertion fails if it's unset)
