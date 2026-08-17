From: "saadndm" <saadndm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneclient{,-unwrapped}: init at 2.16.0
Date: Mon, 17 Aug 2026 22:09:56 +0000
Message-ID: <545530.rc3799175012@nixpkgs.nixlore.dev>
In-Reply-To: <545530.rc3789519228@nixpkgs.nixlore.dev>
References: <545530@nixpkgs.nixlore.dev> <545530.rc3789519228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545530#discussion_r3799175012
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260817220956.qRP_vl2tD-Iya0Te1aunW2eWA4uvP33DYnG5DXvQjfA@z>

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

Thanks for the review, but OneClient and Neovide use different skia versions so I don't think we should do that, https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/go/gopher64/package.nix also duplicates it
