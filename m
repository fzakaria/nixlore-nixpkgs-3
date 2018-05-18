From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockhash: init at 0.3
Date: Fri, 18 May 2018 21:55:48 +0000
Message-ID: <40737.rc189401496@nixpkgs.nixlore.dev>
In-Reply-To: <40737.patch.36c57a9a93ea@nixpkgs.nixlore.dev>
References: <40737@nixpkgs.nixlore.dev> <40737.patch.36c57a9a93ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40737#discussion_r189401496
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/blockhash/default.nix b/pkgs/tools/graphics/blockhash/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "commonsmachinery";
> +    repo = "blockhash";
> +    rev = "v${version}";
> +    sha256 = "15iwljpkykn2711jhls7cwkb23gk6iawlvvk4prl972wic2wlxcj";
> +  };
> +
> +  nativeBuildInputs = [ python ];
> +  buildInputs = [ pkgconfig imagemagick ];

`pkgconfig` usually belongs in `nativeBuildInputs`.
