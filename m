From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyproject-fmt: init at 2.30.6
Date: Sat, 14 Nov 2026 01:02:06 +0000
Message-ID: <572204.rc4570416906@nixpkgs.nixlore.dev>
In-Reply-To: <572204.patch.10dbecef745c@nixpkgs.nixlore.dev>
References: <572204@nixpkgs.nixlore.dev> <572204.patch.10dbecef745c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572204#discussion_r4570416906
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114010206.Jr2xDAOpwxSWsz7xL-2BntEVUAStfDvXCwvtm1sS3Dg@z>

> diff --git a/pkgs/by-name/py/pyproject-fmt/package.nix b/pkgs/by-name/py/pyproject-fmt/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-BHUudUusEdS4Tg2rCWc2ZsvnwCABRMtJ9+7iN/TipMw=";
> +  };
> +
> +  # patch in import from vendored toml-fmt-common
> +  postPatch = ''

Move right after `src`.
