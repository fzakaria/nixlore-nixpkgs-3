From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: fix a segfault when changing profile picture
Date: Thu, 28 Nov 2019 21:10:50 +0000
Message-ID: <74472.rc351927023@nixpkgs.nixlore.dev>
In-Reply-To: <74472.patch.5a465b0b1446@nixpkgs.nixlore.dev>
References: <74472@nixpkgs.nixlore.dev> <74472.patch.5a465b0b1446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74472#discussion_r351927023
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
> @@ -129,6 +142,7 @@ let
>      '';
>    };
>  
> -in if stdenv.isDarwin
> -  then darwin
> -  else linux
> +in

This is another questionable formatting change. It's less clear that the conditional expression is in the body of the `let in`. What's the motivation for this?

I personally don't like the non-indented `then/else` clauses, this is not a statement but an expression, the extra indentation makes it much clearer the clauses are part of an expression.
