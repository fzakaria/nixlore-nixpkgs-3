From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Sun, 16 Jul 2017 16:39:52 +0000
Message-ID: <15095.rc127611061@nixpkgs.nixlore.dev>
In-Reply-To: <15095.patch.d1030ef79e9e@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev> <15095.patch.d1030ef79e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#discussion_r127611061
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11419,121 +11419,123 @@ in
> [...]
> +
>      inherit kernel;
>  
> -    accelio = callPackage ../development/libraries/accelio { };
> +    accelio = self.callPackage ../development/libraries/accelio { };
>  
> -    acpi_call = callPackage ../os-specific/linux/acpi-call {};
> +    acpi_call = self.callPackage ../os-specific/linux/acpi-call {};

I would prefer if this line could be read as `super.callPackage`, in order to avoid mistakes while using the overlays.
