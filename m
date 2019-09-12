From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dehydrated: move to pname syntax, handle docs/manpage.
Date: Thu, 12 Sep 2019 17:34:26 +0000
Message-ID: <68266.rc323863294@nixpkgs.nixlore.dev>
In-Reply-To: <68266.patch.274b8654f580@nixpkgs.nixlore.dev>
References: <68266@nixpkgs.nixlore.dev> <68266.patch.274b8654f580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68266#discussion_r323863294
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/dehydrated/default.nix b/pkgs/tools/admin/dehydrated/default.nix
> @@ -13,9 +10,15 @@ stdenv.mkDerivation rec {
> [...]
>    };
> 
> -  buildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [ makeWrapper ];
> 
>    installPhase = ''
> +    mkdir -p "$out/share/man/man1"
> +    gzip < docs/man/dehydrated.1 > "$out/share/man/man1/dehydrated.1.gz"

Can you use `installManPage` like
```suggestion
    installManPage docs/man/dehydrated.1
```

comes from `installShellFiles`
