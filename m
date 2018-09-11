From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Tue, 11 Sep 2018 20:14:05 +0000
Message-ID: <46534.rc216806474@nixpkgs.nixlore.dev>
In-Reply-To: <46534.rc216771150@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev> <46534.rc216771150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#discussion_r216806474
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -175,6 +191,10 @@ stdenv.mkDerivation ({
>      }
>  
>  
> +  ''
> +  # https://github.com/crosstool-ng/crosstool-ng/issues/591
> +  + lib.optionalString (stdenv.buildPlatform.isDarwin) ''
> +    ulimit -n 2048

I could be wrong on this but I think you will need to use ```darwin.shell_cmds``` to get ulimit and avoid the impurity.
