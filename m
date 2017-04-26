From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: 0.35.0 -> 0.40.0
Date: Wed, 26 Apr 2017 14:49:50 +0000
Message-ID: <25244.rc113473326@nixpkgs.nixlore.dev>
In-Reply-To: <25244.patch.0ee8160aa457@nixpkgs.nixlore.dev>
References: <25244@nixpkgs.nixlore.dev> <25244.patch.0ee8160aa457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25244#discussion_r113473326
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -1,13 +1,23 @@
> [...]
> +    sha256 = "1hb6y5phzd5738rlpz78w8hfzk7sbxj81551mb7bbkkqz8ql1gjw";
>    };
>  
> +  postFixup = ''
> +    pushd $out/bin
> +    # undo shell wrapper as meson tools are called with python
> +    for i in *; do
> +      mv ".$i-wrapped" "$i"

this looks hacky too me, but I did not find a better solution.
