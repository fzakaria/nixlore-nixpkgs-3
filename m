From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-my: init at 1.1.2
Date: Sat, 19 Oct 2019 06:43:26 +0000
Message-ID: <71378.rc336724924@nixpkgs.nixlore.dev>
In-Reply-To: <71378.patch.ddb272bf1d73@nixpkgs.nixlore.dev>
References: <71378@nixpkgs.nixlore.dev> <71378.patch.ddb272bf1d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71378#discussion_r336724924
X-GitHub-Login: jonringer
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

although these names should have never been merged in the first place, renaming them can be a breaking change for people who have created workflows around them. If you're going to change them, I would at least do it in another PR where we aren't conflating the addition of git-my and the issue of naming

@worldofpeace thoughts?
