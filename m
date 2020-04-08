From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dasm: init at 2.20.13
Date: Wed, 08 Apr 2020 17:16:38 +0000
Message-ID: <84739.rc405685508@nixpkgs.nixlore.dev>
In-Reply-To: <84739.patch.43b23b59bb20@nixpkgs.nixlore.dev>
References: <84739@nixpkgs.nixlore.dev> <84739.patch.43b23b59bb20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84739#discussion_r405685508
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dasm/default.nix b/pkgs/development/compilers/dasm/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +	pname = "dasm";
> +	version = "2.20.13";
> +
> +	src = fetchFromGitHub {
> +		owner = "dasm-assembler";
> +		repo = "dasm";
> +		rev = "38c66afbb1773844c8e1bfedc1411d5863edcc49";

```suggestion
		rev = version;
```

We prefer to pin to the tagged release version.
