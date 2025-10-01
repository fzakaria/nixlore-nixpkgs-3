From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Wed, 01 Oct 2025 08:05:26 +0000
Message-ID: <447604.rc2393777224@nixpkgs.nixlore.dev>
In-Reply-To: <447604.patch.9af986d5defb@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev> <447604.patch.9af986d5defb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#discussion_r2393777224
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251001080526.Xg2I3qQ9YfqpH5Uo9ibwEfgykJLmb9ZHsQ7oU1F4UiU@z>

> diff --git a/pkgs/by-name/gl/glide-browser/package.nix b/pkgs/by-name/gl/glide-browser/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +    buildPhase = ''
> +      pnpm bootstrap --offline
> +      # bootstrap includes a default mozconfig but that can mess with options that `buildMozillaMach` sets, so just remove it.
> +      rm engine/mozconfig
> +    '';
> +
> +    installPhase = ''

add pre/postInstall
