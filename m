From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openrazer: init at 2.6.0
Date: Tue, 16 Jul 2019 21:42:59 +0000
Message-ID: <64552.rc304133151@nixpkgs.nixlore.dev>
In-Reply-To: <64552.patch.d2c4d4d6b69d@nixpkgs.nixlore.dev>
References: <64552@nixpkgs.nixlore.dev> <64552.patch.d2c4d4d6b69d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64552#discussion_r304133151
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openrazer/daemon.nix b/pkgs/development/python-modules/openrazer/daemon.nix
> @@ -0,0 +1,76 @@
> [...]
> +    (fetchpatch {
> +      url = https://github.com/openrazer/openrazer/pull/681/commits/feefb86497af6ff7db827e682ae560c12d0aee2f.patch;
> +      sha256 = "0vfwbdx252lz2v9mswi46jcrzd6pfyyxv1pn21l6a8as9gbakqrm";
> +      stripLen = 1;
> +    })
> +  ];
> +
> +  buildInputs = [ makeWrapper ];

`makeWrapper` should always be in `nativeBuildInputs`, because it's executed in the build itself
