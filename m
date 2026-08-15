From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneclient{,-unwrapped}: init at 2.16.0
Date: Sat, 15 Aug 2026 14:12:29 +0000
Message-ID: <545530.rc3789519228@nixpkgs.nixlore.dev>
In-Reply-To: <545530.patch.6ad4e77abf98@nixpkgs.nixlore.dev>
References: <545530@nixpkgs.nixlore.dev> <545530.patch.6ad4e77abf98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545530#discussion_r3789519228
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260815141229.D4LNQmRgRSQNDy64YGOEs3RIbQB5VuyMbyB9aR5fYBE@z>

> diff --git a/pkgs/by-name/on/oneclient/package.nix b/pkgs/by-name/on/oneclient/package.nix
> @@ -0,0 +1,265 @@
> [...]
> +    hash = "sha256-6F6hqxFQN8VfjeD20iyNF3e2Pzri4iBYQrjcDkfgFhA=";
> +  };
> +
> +  cargoHash = "sha256-Bn3i3+kbAmJctJGcm9hhNCqBnEuVheOEggUhJdIomz0=";
> +
> +  env = {
> +    # See pkgs/by-name/ne/neovide/package.nix
> +    SKIA_SOURCE_DIR =

It would be better to import neovide and use 
`inherit (neovide) SKIA_SOURCE_DIR`, to avoid code duplication
