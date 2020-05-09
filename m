From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] guix: init at 1.1.0
Date: Sat, 09 May 2020 07:00:20 +0000
Message-ID: <85463.rc422461411@nixpkgs.nixlore.dev>
In-Reply-To: <85463.rc421684747@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev> <85463.rc421684747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463#discussion_r422461411
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-ssh/default.nix b/pkgs/development/guile-modules/guile-ssh/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "054hd9rzfhb48gc1hw3rphhp0cnnd4bs5qmidy5ygsyvy9ravlad";
> +  };
> +
> +  configureFlags = [ "--with-guilesitedir=\${out}/share/guile/site" ];
> +
> +  postFixup = ''
> +    for f in $out/share/guile/site/ssh/**.scm; do \

See https://github.com/guix-mirror/guix/blob/35c43fcdbb408a5755efebc13241dd9082360aa1/gnu/packages/ssh.scm#L275-L277
