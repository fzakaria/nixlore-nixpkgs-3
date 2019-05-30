From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conmon: 0.0.1pre52_6905a4d -> 0.2.0
Date: Thu, 30 May 2019 08:33:56 +0000
Message-ID: <62213.rc288904588@nixpkgs.nixlore.dev>
In-Reply-To: <62213.rc288754325@nixpkgs.nixlore.dev>
References: <62213@nixpkgs.nixlore.dev> <62213.rc288754325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62213#discussion_r288904588
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/conmon/default.nix b/pkgs/applications/virtualization/conmon/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = project;
> +    rev = "v${version}";
> +    sha256 = "08fgkbv7hq62lcq39za9pm2s2j92ismgrkvfm7acwbvajqh9syjb";
> +  };
> +
> +  nativeBuildInputs = [ git pkgconfig ];
> +  buildInputs = [ glib systemd ] ++
> +                stdenv.lib.optionals (glibc != null) [ glibc glibc.static ];

The main reason behind this is to build it with musl libc and I managed to get systemd (or just the library part) to be built with musl. I changed the optional to `stdenv.hostPlatform.isMusl`.
