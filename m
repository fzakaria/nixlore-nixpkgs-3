From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.legacy_580: 580.196.07 -> 580.196.11.v01
Date: Sat, 26 Dec 2026 21:17:55 +0000
Message-ID: <607425.rc5062848363@nixpkgs.nixlore.dev>
In-Reply-To: <607425.patch.022683979910@nixpkgs.nixlore.dev>
References: <607425@nixpkgs.nixlore.dev> <607425.patch.022683979910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607425#discussion_r5062848363
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -123,14 +123,44 @@ rec {
> [...]
> -    sha256_aarch64 = "sha256-W30jGaHlIoy0emfgdzOlq/thTNjUNQp1AhECI0PSfu0=";
> -    openSha256 = "sha256-vCC4RST8aILkEgmM9i29UEyLORLQ5eRvX2LgNypsO4U=";
> -    settingsSha256 = "sha256-j7ENxh4VYIirMJSVVs2ei+NQULW5an8s4VQEwhVAqhc=";
> -    persistencedSha256 = "sha256-s7nI5BlnUwwPVoDjdete6B2wjDcoVgDd0UK9aZBrk00=";
> -  };
> +  legacy_580 =
> +    (generic {
> +      version = "580.196.11";

> It turns out that NVIDIA now publishes kernel compatibility fixes as a branch outside of schedule official releases.

If this is gonna happen all the time shall we add an openVersion parameter? And similarly, openPatches.
