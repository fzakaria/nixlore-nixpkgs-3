From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update vulkan packages
Date: Wed, 07 Aug 2019 01:11:20 +0000
Message-ID: <66238.rc311334176@nixpkgs.nixlore.dev>
In-Reply-To: <66238.rc311327605@nixpkgs.nixlore.dev>
References: <66238@nixpkgs.nixlore.dev> <66238.rc311327605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66238#discussion_r311334176
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13775,33 +13775,7 @@ in
> [...]
> -      src = fetchFromGitHub {
> -        owner = "KhronosGroup";
> -        repo = "glslang";
> -        rev = "e06c7e9a515b716c731bda13f507546f107775d1";
> -        sha256 = "04y4dd1cqdkd4qffmhgmg3agf9j07ii2w38vpp4jw53ir818bqdq";
> -      };
> -    });
> -  };

Yes, vulkan-validation-layers calls for a specific commit of glslang (and by extension spirv-*) and we should respect that unless we have specific information that it is not necessary to do so.
