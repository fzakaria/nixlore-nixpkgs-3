From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix `hoogleLocal` and `hoogle.nix` WIP
Date: Mon, 07 Aug 2017 23:11:48 +0000
Message-ID: <27991.rc131786622@nixpkgs.nixlore.dev>
In-Reply-To: <27991.rc131742439@nixpkgs.nixlore.dev>
References: <27991@nixpkgs.nixlore.dev> <27991.rc131742439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27991#discussion_r131786622
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -78,6 +79,9 @@ let
>                          then "package-db"
>                          else "package-conf";
>  
> +  # the target dir for haddock documentation
> +  docdir = docoutput: docoutput + "/share/doc";

It’s used in `hoogle.nix`, so I’d like to export it; otherwise `hoogle.nix` breaks everytime this changes (around once half a year).
