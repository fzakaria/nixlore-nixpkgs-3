From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] extract_url: init at 1.6.2
Date: Sat, 25 Aug 2018 21:27:43 +0000
Message-ID: <45624.rc212809446@nixpkgs.nixlore.dev>
In-Reply-To: <45624.patch.c61b0c1fd494@nixpkgs.nixlore.dev>
References: <45624@nixpkgs.nixlore.dev> <45624.patch.c61b0c1fd494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45624#discussion_r212809446
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/extract_url/default.nix b/pkgs/applications/misc/extract_url/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "05589lp15jmcpbj4y9a3hmf6n2gsqrm4ybcyh3hd4j6pc7hmnhny";
> +  };
> +
> +  nativeBuildInputs = [ PodChecker makeWrapper ];
> +  buildInputs = [ perl ] ++ perlDeps;
> +
> +  makeFlags = "prefix=$(out)";

These should probably be lists (see https://github.com/NixOS/nixpkgs/pull/44423)
