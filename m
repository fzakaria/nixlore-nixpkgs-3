From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgbackrest: 2.58.0 -> 2.60.2
Date: Tue, 24 Nov 2026 09:17:56 +0000
Message-ID: <589381.rc4677825395@nixpkgs.nixlore.dev>
In-Reply-To: <589381.patch.961da838dd87@nixpkgs.nixlore.dev>
References: <589381@nixpkgs.nixlore.dev> <589381.patch.961da838dd87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589381#discussion_r4677825395
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124091756.Nfsa4cvx3Zll29E3hU09lyoLJzcx4Z0g9m_vKc-n4Uk@z>

> diff --git a/pkgs/by-name/pg/pgbackrest/package.nix b/pkgs/by-name/pg/pgbackrest/package.nix
> @@ -48,7 +62,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      zlib
>      zstd
> -  ];
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [ systemdLibs ];
> +
> +  # libsystemd (sd_notify) is only available on Linux; the nixpkgs meson hook
> +  # enables auto features by default, so disable the lookup elsewhere.

Same here


```suggestion
```
