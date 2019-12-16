From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: reduce closure size of compiled exes by splitting outputs
Date: Mon, 16 Dec 2019 17:08:37 +0000
Message-ID: <75719.rc358355360@nixpkgs.nixlore.dev>
In-Reply-To: <75719.rc358354710@nixpkgs.nixlore.dev>
References: <75719@nixpkgs.nixlore.dev> <75719.rc358354710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75719#discussion_r358355360
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -56,6 +56,8 @@ let
>        inherit sha256;
>      };
>  
> +    outputs = [ "out" "lib" "bin" "share" ];

"doc" would be a little bit better if you would like.
