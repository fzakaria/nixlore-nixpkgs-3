From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Generalize building of Elixir interpreter
Date: Thu, 29 Jun 2017 17:12:34 +0000
Message-ID: <26716.rc124859893@nixpkgs.nixlore.dev>
In-Reply-To: <26716.rc124680648@nixpkgs.nixlore.dev>
References: <26716@nixpkgs.nixlore.dev> <26716.rc124680648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26716#discussion_r124859893
X-GitHub-Login: ankhers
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

You will have to forgive me, Bash is not my strong suite and this file was just a `git mv` with the version specific information ripped out.

aside from the `"$b" = mix`, what other types of quoting needs to be fixed?
