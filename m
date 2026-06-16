From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 13:54:11 +0000
Message-ID: <531657.rc3421288668@nixpkgs.nixlore.dev>
In-Reply-To: <531657.patch.03bee63463c4@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.patch.03bee63463c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r3421288668
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616135411.55_m6hSovTsKuVrsvuZz6BZPW40GYCc75HoLdRg4WWA@z>

> diff --git a/pkgs/build-support/node/fetch-pnpm-cache/default.nix b/pkgs/build-support/node/fetch-pnpm-cache/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +          install -Dm644 -t "$out/nix" "$pnpmRoot/pnpm-lock.yaml"
> +
> +          runHook postInstall
> +        '';
> +
> +        dontConfigure = true;
> +        dontBuild = true;

Should probably disable `fixup` so it doesn't try to patch any shebangs or anything funny like that.
