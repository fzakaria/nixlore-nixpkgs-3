From: "esteve" <esteve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tangled-knot, tangled-bobbin, tangled-spindle: init at 1.20.2
Date: Tue, 22 Dec 2026 12:38:43 +0000
Message-ID: <605737.rc5017219438@nixpkgs.nixlore.dev>
In-Reply-To: <605737.rc5014477992@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.rc5014477992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5017219438
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222123843.UXOQEsuJapWotAyF0URPBkEvY96JjW8snGn0satfov0@z>

> diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  buildInputs = [
> +    aws-lc
> +    zstd
> +    rust-jemalloc-sys
> +    sqlite
> +  ];
> +
> +  cargoTestFlags = finalAttrs.cargoBuildFlags;

Make sense, I'll file a ticket upstream about this and we could remove this in a future release.
