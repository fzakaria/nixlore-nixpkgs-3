From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Fri, 08 Mar 2019 09:49:46 +0000
Message-ID: <56227.rc263721090@nixpkgs.nixlore.dev>
In-Reply-To: <56227.rc263718588@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev> <56227.rc263718588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#discussion_r263721090
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -36,6 +36,27 @@ let
> [...]
> +      type = types.attrs;
> +      apply = lib.systems.elaborate;
> +      description = "Local system";
> +    };
> +
> +    # FIXME! NOTE: Not all functions are congruent in Nix, @oxij really hopes this is just a bug
> +    # > $ nix-instantiate --eval -E 'with import ./lib; let f = systems.elaborate; x = { system = "x86_64-linux"; }; in f x == f x'
> +    # > false

that's because `(f x).emulator` is LAMBDA, so it's a feature. 
```
nix-repl> f = x: x

nix-repl> f == f
false
```
