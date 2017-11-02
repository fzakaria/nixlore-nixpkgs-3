From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armv7l-linux: add a beagleboard.org kernel + platform.
Date: Thu, 02 Nov 2017 14:22:49 +0000
Message-ID: <31110.rc148546662@nixpkgs.nixlore.dev>
In-Reply-To: <31110.patch.e2349d2e997f@nixpkgs.nixlore.dev>
References: <31110@nixpkgs.nixlore.dev> <31110.patch.e2349d2e997f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31110#discussion_r148546662
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-beagleboard.nix b/pkgs/os-specific/linux/kernel/linux-beagleboard.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "linux";
> +    rev = "${version}";
> +    sha256 = "1kzbbaqmzgvfls1v9jir2ck9vcdd774mq474vhr5x6dqjnnb5kg9";
> +  };
> +
> +  kernelPatches = args.kernelPatches;
> +
> +  features.iwlwifi = true;

I think this `features` section needs to be:
````
  features = {
    efiBootStub = false;
  } // (args.features or {});
````
if `CONFIG_EFI_STUB` is not enabled, or dropped if not (since the default is 'true'). This was changed in commit 8525b78d054ac7ef2c43057d54403846b2d07ccc
