From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfabric: init at 1.10.0
Date: Tue, 28 Apr 2020 15:02:08 +0000
Message-ID: <86218.rc416686863@nixpkgs.nixlore.dev>
In-Reply-To: <86218.patch.75a3a9af8d73@nixpkgs.nixlore.dev>
References: <86218@nixpkgs.nixlore.dev> <86218.patch.75a3a9af8d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86218#discussion_r416686863
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libfabric/default.nix b/pkgs/os-specific/linux/libfabric/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ofiwg";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0amgc5w7qg96r9a21jl92m6jzn4z2j3iyk7jf7kwyzfi4jhlkv89";
> +  };
> +
> +  buildInputs = [ pkgconfig autoreconfHook libpsm2 ];

`pkgconfig` and `autoreconfHook` should be in `nativeBuildInputs`
