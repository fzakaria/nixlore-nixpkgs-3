From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bfg repo cleaner: add top-level aliases
Date: Tue, 02 May 2017 14:39:03 +0000
Message-ID: <25420.rc114334066@nixpkgs.nixlore.dev>
In-Reply-To: <25420.patch.26ab99d9efa7@nixpkgs.nixlore.dev>
References: <25420@nixpkgs.nixlore.dev> <25420.patch.26ab99d9efa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25420#discussion_r114334066
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1117,6 +1117,10 @@ with pkgs;
>      pythonPackages = python2Packages;
>    };
>  
> +  bfg-repo-cleaner = callPackage ../applications/version-management/git-and-tools/bfg-repo-cleaner {};
> +
> +  bfg = bfg-repo-cleaner;

I don't agree with taking this attr in addition to the one above. Most packages get by with a single attr and I think that's sufficient here as well.
