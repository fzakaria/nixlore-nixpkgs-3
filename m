From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Wed, 22 Apr 2020 23:10:12 +0000
Message-ID: <84117.rc413393622@nixpkgs.nixlore.dev>
In-Reply-To: <84117.rc413392234@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev> <84117.rc413392234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r413393622
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu-mainline/default.nix b/pkgs/misc/emulators/yuzu-mainline/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = "20c42dc9ea8bdc208d9d274350af2ff347876c76";
> +    sha256 = "0s9p5di9kcr8sh6iipv21b74c4dhn37an4khy4y7b9s9y8p1haim";
> +  };
> +
> +  nativeBuildInputs = [ cmake libressl ];
> +  buildInputs = [ SDL2 qtbase python2 alsaLib ]
> +  ++ stdenv.lib.optionals useVulkan [ vulkan-loader vulkan-headers ];
> +  cmakeFlags = stdenv.lib.optionals (!useVulkan) [ "DENABLE_VULKAN=No" ];

I thought it adds that automatically? I wasn't using one before when i had to use this because of an issue on yuzu's end either, that worked perfectly fine.

Edit: Looking through the codebase all applications i can quickly find use one, guess i misremembered. Apologies.
