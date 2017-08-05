From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Expand hardened config
Date: Sat, 05 Aug 2017 20:45:55 +0000
Message-ID: <27970.rc131529261@nixpkgs.nixlore.dev>
In-Reply-To: <27970.patch.ff10bafd0052@nixpkgs.nixlore.dev>
References: <27970@nixpkgs.nixlore.dev> <27970.patch.ff10bafd0052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27970#discussion_r131529261
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12043,7 +12043,7 @@ with pkgs;
>      ];
>      extraConfig = import ../os-specific/linux/kernel/hardened-config.nix {
>        inherit stdenv;
> -      inherit (linux) version;
> +      inherit (linux_hardened_copperhead) version;

I'm fairly certain copperhead uses stricter defaults than vanilla, so if we standardise on it some of what has been set above may be strictly redundant.
