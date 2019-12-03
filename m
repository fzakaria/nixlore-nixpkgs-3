From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpe-ltfs: init at 3.4.2_Z7550-02501
Date: Tue, 03 Dec 2019 19:25:23 +0000
Message-ID: <74814.rc353375773@nixpkgs.nixlore.dev>
In-Reply-To: <74814.patch.ff3cb95cf97b@nixpkgs.nixlore.dev>
References: <74814@nixpkgs.nixlore.dev> <74814.patch.ff3cb95cf97b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74814#discussion_r353375773
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/hpe-ltfs/default.nix b/pkgs/tools/backup/hpe-ltfs/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "hpe-ltfs";
> +    sha256 = "193593hsc8nf5dn1fkxhzs1z4fpjh64hdkc8q6n9fgplrpxdlr4s";
> +  };
> +
> +  sourceRoot = "source/ltfs";
> +
> +  buildInputs = [ 
> +    fuse icu pkgconfig libxml2 libuuid

```suggestion
    fuse icu  libxml2 libuuid
```

move pkgconfig to `nativeBuildInputs`.
