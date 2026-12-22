From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tangled-knot, tangled-bobbin, tangled-spindle: init at 1.20.2
Date: Tue, 22 Dec 2026 09:12:25 +0000
Message-ID: <605737.rc5014544544@nixpkgs.nixlore.dev>
In-Reply-To: <605737.patch.52aef508a28b@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.patch.52aef508a28b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5014544544
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222091225.7biDvo2__A66WZ_UF4NtbDFGF8r6lrAEvMXNW-WpaIg@z>

> diff --git a/pkgs/by-name/ta/tangled-bobbin/package.nix b/pkgs/by-name/ta/tangled-bobbin/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    pkg-config
> +    protobuf
> +  ];
> +
> +  buildInputs = [
> +    aws-lc
> +    zstd
> +    # bobbin enables tikv-jemallocator's unprefixed_malloc_on_supported_platforms

This one is actually so annoying, they should be consistent in their monorepo with prefixed vs unprefixed jemalloc :D
