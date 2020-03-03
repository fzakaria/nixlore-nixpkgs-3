From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter.builtGrammars: build parser libraries
Date: Tue, 03 Mar 2020 17:23:32 +0000
Message-ID: <81412.rc387175442@nixpkgs.nixlore.dev>
In-Reply-To: <81412.patch.850eb1fb4879@nixpkgs.nixlore.dev>
References: <81412@nixpkgs.nixlore.dev> <81412.patch.850eb1fb4879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81412#discussion_r387175442
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -26,15 +27,20 @@ let
>      inherit writeShellScript nix-prefetch-git curl jq xe src;
>    };
>  
> +  fetch = (v: fetchgit {inherit (v) url rev sha256 fetchSubmodules; });

`fetchGrammar`
