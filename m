From: "flaviut" <flaviut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clion,rider: 2026.2.* -> 2026.3.2
Date: Mon, 30 Nov 2026 13:02:49 +0000
Message-ID: <593357.rc4739543682@nixpkgs.nixlore.dev>
In-Reply-To: <593357.rc4728954093@nixpkgs.nixlore.dev>
References: <593357@nixpkgs.nixlore.dev> <593357.rc4728954093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593357#discussion_r4739543682
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130130249.S1Z6HHPPyl94PeUGs6db0ZhMWt_cMzaEnIsbY03qgiI@z>

> diff --git a/pkgs/by-name/cl/clion/package.nix b/pkgs/by-name/cl/clion/package.nix
> @@ -39,7 +38,17 @@ in
> [...]
> +  ];
> +
> +  env = lib.optionalAttrs stdenv.hostPlatform.isLinux {
> +    jetbrainsDotnetBackend = "plugins/clion-radler/DotFiles";
> +  };
> +
> +  # The debugger agent runs on Android, where liblog.so is provided by the OS.
> +  autoPatchelfIgnoreMissingDeps = lib.optionals stdenv.hostPlatform.isLinux [ "liblog.so" ];

It could but it's not related to .NET and I don't think its worth the trouble to make a new hook
