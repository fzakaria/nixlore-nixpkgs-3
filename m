From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] all-packages: move aliases to aliases.nix
Date: Tue, 01 May 2018 14:59:05 +0000
Message-ID: <39686.rc185241665@nixpkgs.nixlore.dev>
In-Reply-To: <39686.rc185018148@nixpkgs.nixlore.dev>
References: <39686@nixpkgs.nixlore.dev> <39686.rc185018148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39686#discussion_r185241665
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -17,17 +17,31 @@ let
>        dontDistribute alias
>      else alias;
>  
> +  # Make sure that we are not shadowing something from
> +  # all-packages.nix.
> +  checkInPkgs = n: alias: if builtins.hasAttr n self

aliases is called with "import ./aliases.nix super" - so I think it works okay. Not sure if this is incorrect though.
