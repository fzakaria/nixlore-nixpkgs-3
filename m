From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter.builtGrammars: build parser libraries
Date: Wed, 04 Mar 2020 08:02:57 +0000
Message-ID: <81412.rc387500897@nixpkgs.nixlore.dev>
In-Reply-To: <81412.rc387175994@nixpkgs.nixlore.dev>
References: <81412@nixpkgs.nixlore.dev> <81412.rc387175994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81412#discussion_r387500897
X-GitHub-Login: Profpatsch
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

Let’s add that as a comment
