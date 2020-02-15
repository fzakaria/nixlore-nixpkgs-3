From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.15.7 -> 0.16.4
Date: Sat, 15 Feb 2020 05:42:07 +0000
Message-ID: <80163.rc379747477@nixpkgs.nixlore.dev>
In-Reply-To: <80163.patch.9131efe52d72@nixpkgs.nixlore.dev>
References: <80163@nixpkgs.nixlore.dev> <80163.patch.9131efe52d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80163#discussion_r379747477
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -58,32 +38,34 @@ let
> [...]
>  
> +  # Compile web assembly with emscripten. The --debug flag prevents us from
> +  # minifying the JavaScript; passing it allows us to side-step more Node
> +  # JS dependencies for installation.
> +  preBuild = ''
> +    HOME=/tmp
> +    bash ./script/build-wasm --debug
> +  '';

We now support web assembly and can remove our old patch (which didn't apply cleanly) and vendoring hacks.  Someone who wants to go really above and beyond could also get the JS minify step working, but I'm satisfied taking it to this point.
