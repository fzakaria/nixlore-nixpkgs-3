From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: init at 8.0.0
Date: Wed, 31 May 2017 00:57:02 +0000
Message-ID: <26262.rc119250218@nixpkgs.nixlore.dev>
In-Reply-To: <26262.patch.b67d01a0e9d8@nixpkgs.nixlore.dev>
References: <26262@nixpkgs.nixlore.dev> <26262.patch.b67d01a0e9d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26262#discussion_r119250218
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v8.nix b/pkgs/development/web/nodejs/v8.nix
> @@ -0,0 +1,22 @@
> [...]
> +    version = "8.0.0";
> +    name = "${baseName}-${version}";
> +    src = fetchurl {
> +      url = "https://nodejs.org/download/release/v${version}/node-v${version}.tar.xz";
> +      sha256 = "072g2zv58aa5zxs8fs9bdsi3mqklf2yj9mf58yjg5frbcfikm395";
> +    };
> +
> +    patches = stdenv.lib.optionals stdenv.isDarwin [ ./no-xcode-v7.patch ];

This patch still apply?
