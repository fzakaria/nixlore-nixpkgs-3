From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] richgo: Init at 0.2.8
Date: Sun, 16 Sep 2018 12:20:12 +0000
Message-ID: <46691.rc217912312@nixpkgs.nixlore.dev>
In-Reply-To: <46691.patch.18e1eee667e8@nixpkgs.nixlore.dev>
References: <46691@nixpkgs.nixlore.dev> <46691.patch.18e1eee667e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46691#discussion_r217912312
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/richgo/default.nix b/pkgs/development/tools/richgo/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kyoh86";
> +    repo = "richgo";
> +    rev = "v${version}";
> +    sha256 = "0kbwl3a2gima23zmahk0jxp7wga91bs927a1rp5xl889ikng1n4j";
> +  };
> +
> +  goDeps = ./deps.nix;

It looks to me like the release tarball already contains the vendored deps correctly. Have you checked whether `goDeps` is necessary?
