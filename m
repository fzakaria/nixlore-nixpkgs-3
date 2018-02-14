From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.7.1 -> 0.8.0, install shell completions
Date: Wed, 14 Feb 2018 18:31:05 +0000
Message-ID: <34888.rc168268076@nixpkgs.nixlore.dev>
In-Reply-To: <34888.rc167568298@nixpkgs.nixlore.dev>
References: <34888@nixpkgs.nixlore.dev> <34888.rc167568298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34888#discussion_r168268076
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
> @@ -1,23 +1,28 @@
> [...]
> +  cargoSha256 = "0q44qa9myrzg42q0lvclpk5nypmf0q7v3xy5nnsb28j3imvcrs4p";
> +
> +  nativeBuildInputs = [ asciidoc libxslt ];
>  
>    preFixup = ''
>      mkdir -p "$out/man/man1"
> -    cp "$src/doc/rg.1" "$out/man/man1"
> +    cp target/release/build/ripgrep-*/out/rg.1 "$out/man/man1/"

Why can't it be a native input? It's a build time dependency.
