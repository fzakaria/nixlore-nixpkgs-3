From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Wed, 29 Aug 2018 22:14:40 +0000
Message-ID: <45682.rc213851738@nixpkgs.nixlore.dev>
In-Reply-To: <45682.patch.43110d8af50e@nixpkgs.nixlore.dev>
References: <45682@nixpkgs.nixlore.dev> <45682.patch.43110d8af50e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682#discussion_r213851738
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
> @@ -1,22 +1,35 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0cjsyn681xsg89lirlll5pqlsqg2vnk1278iiicmzjy2a2v8x7zq";
>    };
>  
>    outputs = [ "bin" "out" "dev" ];
>  
> -  buildInputs = [ cmake unzip ] ++ lib.optional stdenv.isDarwin boost;
> +  nativeBuildInputs = [ cmake pkgconfig git ];

Could you try to get rid of git? Or at least add a todo comment.
