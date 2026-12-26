From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.legacy_580: 580.196.07 -> 580.196.11.v01
Date: Sat, 26 Dec 2026 21:33:22 +0000
Message-ID: <607425.rc5062908986@nixpkgs.nixlore.dev>
In-Reply-To: <607425.rc5062848363@nixpkgs.nixlore.dev>
References: <607425@nixpkgs.nixlore.dev> <607425.rc5062848363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607425#discussion_r5062908986
X-GitHub-Login: Kiskae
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

> > It turns out that NVIDIA now publishes kernel compatibility fixes as a branch outside of schedule official releases.
> 
> If this is gonna happen all the time shall we add an openVersion parameter? And similarly, openPatches.

1. I don't know, I just noticed these branches exist and don't know what their update policy is going to be.
2. They aren't tagged, so we would need to specify the revision and wire up the options.

(`patchesOpen` already exist, but to be honest this PR has shown that the current patch configuration is a bit of a mess)



> I think there isn't much value in bumping the 580 open kernel in isolation, is there? The legacy 580 drivers mostly serve users without a GSP (so GTX 10xx and older), which can't use the open drivers anyway.

Seems to be the case, which makes it *great* that NVIDIA only supplies these fixes for the open driver.

Although it is still a LTS branch which receives support until late 2028; personally the current LTS branch has been having issues so I might need to fall back at some point.
