From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch: 0.3.0 -> 0.3.1
Date: Thu, 16 Apr 2020 21:07:28 +0000
Message-ID: <85367.rc409848818@nixpkgs.nixlore.dev>
In-Reply-To: <85367.patch.5894f3990c51@nixpkgs.nixlore.dev>
References: <85367@nixpkgs.nixlore.dev> <85367.patch.5894f3990c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85367#discussion_r409848818
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-prefetch/default.nix b/pkgs/tools/package-management/nix-prefetch/default.nix
> @@ -1,67 +1,74 @@
> [...]
> -  configurePhase = ''
> -    . configure.sh
> -  '';
> +  dontConfigure = true;
>  
>    buildPhase = ''
> -    a2x -f manpage doc/nix-prefetch.1.asciidoc
> +    a2x -a revdate=$(date --date=@$(cat $src/.timestamp) +%d/%m/%Y) \

Not sure if Nix already does this for us, but do we need to add `--utc` to make it more pure?
