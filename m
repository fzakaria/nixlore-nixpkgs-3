From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] WIP: treewide: Always prefix compilers
Date: Tue, 07 Aug 2018 15:26:22 +0000
Message-ID: <44583.rc208276896@nixpkgs.nixlore.dev>
In-Reply-To: <44583.patch.b22851023a4a@nixpkgs.nixlore.dev>
References: <44583@nixpkgs.nixlore.dev> <44583.patch.b22851023a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44583#discussion_r208276896
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -23,16 +23,35 @@ let
> [...]
> +      # `$(..)` expanded by make alone
> +      "HOSTCC:=$(BUILD_CC)"
> +      "HOSTCXX:=$(BUILD_CXX)"
> +    ];
> +
> +    # Skip clean on darwin, case-sensitivity issues.
> +    buildPhase = lib.optionalString (!buildPlatform.isDarwin) ''
> +      make mrproper $makeFlags

Can you use buildFlags & checkFlags here instead?
