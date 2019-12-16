From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: reduce closure size of compiled exes by splitting outputs
Date: Mon, 16 Dec 2019 18:13:08 +0000
Message-ID: <75719.rc358386112@nixpkgs.nixlore.dev>
In-Reply-To: <75719.rc358354710@nixpkgs.nixlore.dev>
References: <75719@nixpkgs.nixlore.dev> <75719.rc358354710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75719#discussion_r358386112
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -56,6 +56,8 @@ let
>        inherit sha256;
>      };
>  
> +    outputs = [ "out" "lib" "bin" "share" ];

`share` has stuff like shell completions, the manpage, a bunch of html docs, and the license... I'm not sure it matters since this gets all symlinked into `$out` anyway, but if you feel strongly about it i don't mind removing it either.
