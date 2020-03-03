From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter.builtGrammars: build parser libraries
Date: Tue, 03 Mar 2020 20:30:18 +0000
Message-ID: <81412.rc387275624@nixpkgs.nixlore.dev>
In-Reply-To: <81412.rc387175994@nixpkgs.nixlore.dev>
References: <81412@nixpkgs.nixlore.dev> <81412.rc387175994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81412#discussion_r387275624
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -26,15 +27,20 @@ let
> [...]
>              (name: grammar: "ln -s ${fetch grammar} $out/${name}\n")
>              (import ./grammars))));
>  
> +  builtGrammars = let
> +    change = name: grammar:
> +      callPackage ./library.nix { language = name; version = "placeholder"; source = fetch grammar;}
> +    ;
> +    in lib.mapAttrs change (removeAttrs (import ./grammars) ["typescript"]);

`error: /nix/store/p4azyipnwcq6sv33wl0vd5b5xm5qfrir-tree-sitter-typescript-aa950f5/src/parser.c: No such file or directory`
Lets see if someone needs it, otherwise no need to specialcase.
