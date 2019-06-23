From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sccache: init at 0.2.8
Date: Sun, 23 Jun 2019 00:10:22 +0000
Message-ID: <63648.rc296460855@nixpkgs.nixlore.dev>
In-Reply-To: <63648.patch.50602eb29957@nixpkgs.nixlore.dev>
References: <63648@nixpkgs.nixlore.dev> <63648.patch.50602eb29957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63648#discussion_r296460855
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sccache/default.nix b/pkgs/development/tools/misc/sccache/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  cargoSha256 = "1lafzin92h1hb1hqmbrsxja44nj8mpbsxhwcjr6rf5yrclgwmcxj";
> +  cargoBuildFlags = [ "--features=all" ];
> +  nativeBuildInputs = [
> +    pkgconfig cargo rustc
> +  ];
> +  buildInputs = [
> +    openssl
> +  ];

To build on darwin (tested macos 10.13) this needs `++ stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security` added to `buildInputs`
