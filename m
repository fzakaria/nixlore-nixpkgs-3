From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drone-cli: add package
Date: Mon, 09 Jul 2018 23:04:48 +0000
Message-ID: <43244.rc201174331@nixpkgs.nixlore.dev>
In-Reply-To: <43244.patch.fb25fe787957@nixpkgs.nixlore.dev>
References: <43244@nixpkgs.nixlore.dev> <43244.patch.fb25fe787957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43244#discussion_r201174331
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/drone-cli/default.nix b/pkgs/development/tools/continuous-integration/drone-cli/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "drone";
> +    repo = "drone-cli";
> +    rev = revision;
> +    sha256 = "1vvilpqyx9jl0lc9hr73qxngwhwbyk81fycal7ys1w59gv9hxrh9";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    maintainers = with maintainers; [ bricewge ];

Eval fails here because you are not yet listed as a maintainer in  `maintainers/maintainer-list.nix`. Please add yourself to this list.
