From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cd-hit: init at 4.8.1
Date: Tue, 26 Mar 2019 21:23:55 +0000
Message-ID: <58362.rc269321653@nixpkgs.nixlore.dev>
In-Reply-To: <58362.patch.9fbf8625f190@nixpkgs.nixlore.dev>
References: <58362@nixpkgs.nixlore.dev> <58362.patch.9fbf8625f190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58362#discussion_r269321653
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/cd-hit/default.nix b/pkgs/applications/science/biology/cd-hit/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "032nva6iiwmw59gjipm1mv0xlcckhxsf45mc2qbnv19lbis0q22i";
> +  };
> +
> +  buildInputs = [ zlib perl ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    PREFIX=$out/bin make install

Overriding phases breaks features of generic builder. Try using `makeFlags` to set prefix and `preInstall` to create the directory.
