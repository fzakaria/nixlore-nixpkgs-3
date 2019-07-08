From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockbook: init at 0.3.1
Date: Mon, 08 Jul 2019 17:30:10 +0000
Message-ID: <64399.rc301214372@nixpkgs.nixlore.dev>
In-Reply-To: <64399.patch.9c0915e88ef0@nixpkgs.nixlore.dev>
References: <64399@nixpkgs.nixlore.dev> <64399.patch.9c0915e88ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64399#discussion_r301214372
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/blockbook/default.nix b/pkgs/servers/blockbook/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = "blockbook";
> +    rev = "v${version}";
> +    sha256 = "0qgd1f3b4vavw55mvpvwvlya39dx1c3kjsc7n46nn7kpc152jv1l";
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  propagatedBuildInputs = [ bzip2 zlib snappy zeromq lz4 ];

```suggestion
  buildInputs = [ bzip2 zlib snappy zeromq lz4 ];
```

I'm not sure whether `propagatedBuildInputs` is useful for non python projects/dependencies. But those should be `buildInputs` because they're needed at build time and at run time. Nix will include them in the closure when it detects that references to them are embedded in the binary.
