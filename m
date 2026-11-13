From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneclient{,-unwrapped}: init at 2.16.0
Date: Fri, 13 Nov 2026 19:19:43 +0000
Message-ID: <545530.rc4567594900@nixpkgs.nixlore.dev>
In-Reply-To: <545530.patch.6ad4e77abf98@nixpkgs.nixlore.dev>
References: <545530@nixpkgs.nixlore.dev> <545530.patch.6ad4e77abf98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545530#discussion_r4567594900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113191943.PIgTc4zlXnvDTBP2nq1W9GFxKXRHrlsFFSYy9K1HwlQ@z>

> diff --git a/pkgs/by-name/on/oneclient/package.nix b/pkgs/by-name/on/oneclient/package.nix
> @@ -0,0 +1,279 @@
> [...]
> +
> +  env = {
> +    SKIA_SOURCE_DIR =
> +      let
> +        repo = fetchFromGitHub {
> +          owner = "rust-skia";
> +          repo = "skia";
> +          # see rust-skia:skia-bindings/Cargo.toml#package.metadata skia

Should we check this with some shell code and fail when it no longer matches the version?
