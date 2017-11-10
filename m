From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] awscli: 1.11.162 -> 1.11.185
Date: Fri, 10 Nov 2017 17:56:44 +0000
Message-ID: <31488.rc150299623@nixpkgs.nixlore.dev>
In-Reply-To: <31488.patch.d191bede7b37@nixpkgs.nixlore.dev>
References: <31488@nixpkgs.nixlore.dev> <31488.patch.d191bede7b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31488#discussion_r150299623
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8384,13 +8267,15 @@ in {
> [...]
> +
>    feedgen = callPackage ../development/python-modules/feedgen { };
>  
>    feedgenerator = callPackage ../development/python-modules/feedgenerator {
>      inherit (pkgs) glibcLocales;
>    };
>  
> +  s3transfer = callPackage ../development/python-modules/s3transfer { };

Maybe you didn't mean to move `s3transfer` here from its old place far below?
