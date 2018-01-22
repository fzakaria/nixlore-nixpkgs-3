From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: init at 2.5.3a
Date: Mon, 22 Jan 2018 23:52:41 +0000
Message-ID: <34156.rc163106424@nixpkgs.nixlore.dev>
In-Reply-To: <34156.rc163092974@nixpkgs.nixlore.dev>
References: <34156@nixpkgs.nixlore.dev> <34156.rc163092974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34156#discussion_r163106424
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/star/default.nix b/pkgs/applications/science/biology/star/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "1fd9xl7i1zxgsxn2qf6gz8s42g2djm29qmp6qb35d8nnxh8ns54x";
> +  };
> +
> +  buildInputs = [ zlib ];
> +
> +  buildPhase = ''
> +    cd source
> +    sed 's/\/bin\/rm/rm/g' Makefile > Makefile2

Use another separator to avoid escaping slashes. Also, use inline sed processing to avoid extra `mv`.
```sh
sed 's:/bin/rm:rm/g' -i Makefile
```
