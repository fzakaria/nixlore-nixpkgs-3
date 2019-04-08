From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.cleanSourceFilter: Filter all .git, not just directories
Date: Mon, 08 Apr 2019 14:21:01 +0000
Message-ID: <58815.rc273072160@nixpkgs.nixlore.dev>
In-Reply-To: <58815.rc272875426@nixpkgs.nixlore.dev>
References: <58815@nixpkgs.nixlore.dev> <58815.rc272875426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58815#discussion_r273072160
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -13,7 +13,7 @@ rec {
>    # directories, as well as backup files (*~).
>    cleanSourceFilter = name: type: let baseName = baseNameOf (toString name); in ! (
>      # Filter out Subversion and CVS directories.

Good catch, did that
