From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dasm: init at 2.20.13
Date: Mon, 15 Jun 2020 17:52:36 +0000
Message-ID: <84739.rc440346558@nixpkgs.nixlore.dev>
In-Reply-To: <84739.patch.43b23b59bb20@nixpkgs.nixlore.dev>
References: <84739@nixpkgs.nixlore.dev> <84739.patch.43b23b59bb20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84739#discussion_r440346558
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dasm/default.nix b/pkgs/development/compilers/dasm/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +	configurePhase = false;
> +	installPhase = ''
> +		mkdir -p $out/bin
> +		install bin/* $out/bin
> +	'';
> +
> +	preCheck = ''
> +		patchShebangs ./tests/

```suggestion
		patchShebangs ./test/
```
