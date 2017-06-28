From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Generalize building of Elixir interpreter
Date: Wed, 28 Jun 2017 23:23:16 +0000
Message-ID: <26716.rc124680648@nixpkgs.nixlore.dev>
In-Reply-To: <26716.patch.6db77ccef456@nixpkgs.nixlore.dev>
References: <26716@nixpkgs.nixlore.dev> <26716.patch.6db77ccef456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26716#discussion_r124680648
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +    postFixup = ''
> +      # Elixir binaries are shell scripts which run erl. Add some stuff
> +      # to PATH so the scripts can run without problems.
> +
> +      for f in $out/bin/*; do
> +       b=$(basename $f)
> +        if [ $b == "mix" ]; then continue; fi

Please fix your quoting everywhere. 

` "$b" = mix` is correct and shorter, for example. Also instead of using `continue`, you can also just use `!=`
