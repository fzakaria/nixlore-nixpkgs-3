From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: reduce closure size of compiled exes by splitting outputs
Date: Mon, 16 Dec 2019 17:07:24 +0000
Message-ID: <75719.rc358354710@nixpkgs.nixlore.dev>
In-Reply-To: <75719.patch.42cc7428bc15@nixpkgs.nixlore.dev>
References: <75719@nixpkgs.nixlore.dev> <75719.patch.42cc7428bc15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75719#discussion_r358354710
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

"share" is a little bit unusual. For instance, we don't have a lib.getShare, like we do for lib.getDev, lib.getLib, and lib.getBin. Unless the share & out outputs are intentionally separate, I would recommend just putting share in $out.
