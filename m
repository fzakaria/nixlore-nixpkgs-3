From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] genpass: init at 0.4.1
Date: Sat, 02 May 2020 00:42:10 +0000
Message-ID: <86504.rc418795367@nixpkgs.nixlore.dev>
In-Reply-To: <86504.patch.bd2928af83fb@nixpkgs.nixlore.dev>
References: <86504@nixpkgs.nixlore.dev> <86504.patch.bd2928af83fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86504#discussion_r418795367
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/genpass/default.nix b/pkgs/tools/security/genpass/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "v" + version;
> +    sha256 = "1b22m7g55k5ry0vwyd8pakh8rmfkhk37qy5r74cn3n5pv3fcwini";
> +  };
> +
> +  cargoSha256 = "1p6l64s9smhwka8bh3pamqimamxziad859i62nrmxzqc49nq5s7m";
> +
> +  buildInputs = [
> +    git openssl pkgconfig

```suggestion
    git
    openssl
    pkgconfig
```

(just looks nicer and makes diffs easier to read, if you ever have to add more dependencies down the line)
