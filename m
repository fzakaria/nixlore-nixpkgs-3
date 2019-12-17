From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda-categories: init at 0.1
Date: Tue, 17 Dec 2019 09:22:46 +0000
Message-ID: <74773.rc358679661@nixpkgs.nixlore.dev>
In-Reply-To: <74773.rc358543016@nixpkgs.nixlore.dev>
References: <74773@nixpkgs.nixlore.dev> <74773.rc358543016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74773#discussion_r358679661
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/agda-categories/depend.patch b/pkgs/development/libraries/agda/agda-categories/depend.patch
> @@ -0,0 +1,9 @@
> +diff --git a/agda-categories.agda-lib b/agda-categories.agda-lib
> +index cc76242..888b196 100644
> +--- a/agda-categories.agda-lib
> ++++ b/agda-categories.agda-lib
> +@@ -1,3 +1,2 @@
> + name: agda-categories
> +-depend: standard-library

The problem is that the default for all the agda-lib stuff is `~/.agda` which isn't a very convenient location for nix. I believe this can be modified by the `AGDA_DIR` environment variable so I might have a play around at some point if I have time. I wonder if wrapping agda to have this set to some nix generated folder would allow the agda builder to be simpler/ make an `agdaWithPackages` derivation very easy
