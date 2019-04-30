From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/refind: init
Date: Tue, 30 Apr 2019 17:11:49 +0000
Message-ID: <58121.rc279850317@nixpkgs.nixlore.dev>
In-Reply-To: <58121.rc278112892@nixpkgs.nixlore.dev>
References: <58121@nixpkgs.nixlore.dev> <58121.rc278112892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58121#discussion_r279850317
X-GitHub-Login: betaboon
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

@Infinisil i don't quite understand.
so you are suggesting  `assertion = config.boot.kernelPackages.kernel.features.efiBootStub or true;` instead ?
