From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] uboot: add RockPro64 support, fix Rock64 build, misc related changes
Date: Sat, 05 Jan 2019 10:51:29 +0000
Message-ID: <53170.rc245474225@nixpkgs.nixlore.dev>
In-Reply-To: <53170.patch.404773e33673@nixpkgs.nixlore.dev>
References: <53170@nixpkgs.nixlore.dev> <53170.patch.404773e33673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53170#discussion_r245474225
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/rockpro64.nix b/pkgs/misc/uboot/rockpro64.nix
> @@ -0,0 +1,37 @@
> [...]
> +  rkbin = fetchFromGitHub {
> +    owner = "ayufan-rock64";
> +    repo = "rkbin";
> +    rev = "af17d09dee19b41f4f01e1722eaf6911fb296245";
> +    sha256 = "189f7h6wj2yrcc5ga103jnyysykf9j3j9p1vcy7791bxwxqxnggf";
> +  };
> +in buildUBoot rec {
> +  name = "uboot-${defconfig}-${version}";

pname = "uboot-${defconfig}";
