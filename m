From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-my: init at 1.1.2
Date: Sat, 19 Oct 2019 22:17:28 +0000
Message-ID: <71378.rc336755737@nixpkgs.nixlore.dev>
In-Reply-To: <71378.rc336724924@nixpkgs.nixlore.dev>
References: <71378@nixpkgs.nixlore.dev> <71378.rc336724924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71378#discussion_r336755737
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
> @@ -147,39 +149,43 @@ let
> [...]
>    };
>  
> -  svn-all-fast-export = libsForQt5.callPackage ./svn-all-fast-export { };
> -
>    tig = callPackage ./tig { };
>  
> -  topGit = callPackage ./topgit { };
> +  top-git = callPackage ./topgit { };

It seems @bb010g established aliases so if someone relies on them the alias will make it backwards compatible.
Though it would be better in a PR, but I believe no one has issues with hyphenated attribute names anymore.
