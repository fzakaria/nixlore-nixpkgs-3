From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mgba: 0.10.5 -> 0.11.0
Date: Thu, 24 Dec 2026 06:30:59 +0000
Message-ID: <606794.rc5043040669@nixpkgs.nixlore.dev>
In-Reply-To: <606794.patch.c0f0d3ef6faf@nixpkgs.nixlore.dev>
References: <606794@nixpkgs.nixlore.dev> <606794.patch.c0f0d3ef6faf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606794#discussion_r5043040669
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224063059.ZF0Jja9EgoKuM1hWmekkpz1MMG3qYSCWT69IIlsG1_A@z>

> diff --git a/pkgs/by-name/mg/mgba/package.nix b/pkgs/by-name/mg/mgba/package.nix
> @@ -1,82 +1,79 @@
> [...]
>    lua5_2_compat,
>    minizip,
>    pkg-config,
> -  stdenv,
> +  qt6,
> +  sdl3,
>    wrapGAppsHook3,
>    enableDiscordRpc ? false,

Could you add `json_c` to `buildInputs`? CMake reports `Requested module json-c missing for feature USE_JSON_C. Feature disabled.`, which turns off the new scripting storage API. It builds fine with it added.
