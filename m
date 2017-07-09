From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Generalize building of Elixir interpreter
Date: Sun, 09 Jul 2017 00:43:36 +0000
Message-ID: <26716.rc126293184@nixpkgs.nixlore.dev>
In-Reply-To: <26716.rc124680648@nixpkgs.nixlore.dev>
References: <26716@nixpkgs.nixlore.dev> <26716.rc124680648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26716#discussion_r126293184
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

I was not aware of that. In that case, don't worry about it.
