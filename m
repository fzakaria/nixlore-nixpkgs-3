From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.7.1 -> 0.8.0, install shell completions
Date: Mon, 12 Feb 2018 14:23:00 +0000
Message-ID: <34888.rc167568298@nixpkgs.nixlore.dev>
In-Reply-To: <34888.patch.d0501e96ba0b@nixpkgs.nixlore.dev>
References: <34888@nixpkgs.nixlore.dev> <34888.patch.d0501e96ba0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34888#discussion_r167568298
X-GitHub-Login: bkchr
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

I build with your changes locally and the manpage can be found in the following path: `./source/target/release/build/ripgrep-f969427e20cd23eb/out/rg.1.txt`
