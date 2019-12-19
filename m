From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Tebreak, minia, last, bx-python, python-lzo
Date: Thu, 19 Dec 2019 21:23:00 +0000
Message-ID: <75900.rc360123166@nixpkgs.nixlore.dev>
In-Reply-To: <75900.rc359708923@nixpkgs.nixlore.dev>
References: <75900@nixpkgs.nixlore.dev> <75900.rc359708923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75900#discussion_r360123166
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/last/default.nix b/pkgs/applications/science/biology/last/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    url = "http://last.cbrc.jp/last-${version}.zip";
> +    sha256 = "0mgbhd01m9riqza2gx56qk6x5682kg71zflhisr6d3q05wrv103f";
> +  };
> +
> +  nativeBuildInputs = [ unzip ];
> +  buildInputs = [ zlib python3 ];
> +
> +  installPhase = "make install prefix=$out";

placeholder builtin is meant to handle this
```suggestion
  makeFlags = [ "prefix=${placeholder "out"}" ];
```
