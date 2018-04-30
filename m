From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] all-packages: move aliases to aliases.nix
Date: Mon, 30 Apr 2018 15:19:01 +0000
Message-ID: <39686.rc185018148@nixpkgs.nixlore.dev>
In-Reply-To: <39686.patch.485e4a614e8b@nixpkgs.nixlore.dev>
References: <39686@nixpkgs.nixlore.dev> <39686.patch.485e4a614e8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39686#discussion_r185018148
X-GitHub-Login: Ericson2314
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

Shouldn't this be `super`?
