From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clion,rider: 2026.2.* -> 2026.3.2
Date: Sat, 28 Nov 2026 21:53:52 +0000
Message-ID: <593357.rc4728954093@nixpkgs.nixlore.dev>
In-Reply-To: <593357.patch.4bcaf1e201f3@nixpkgs.nixlore.dev>
References: <593357@nixpkgs.nixlore.dev> <593357.patch.4bcaf1e201f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593357#discussion_r4728954093
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128215352.XZOTVhqQK2F8GLkQTUeHMto-OoKS2pH_ykJ0rdtlbs0@z>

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

Can't this also go into the hook?
