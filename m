From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.cleanSourceFilter: Filter all .git, not just directories
Date: Mon, 08 Apr 2019 03:23:25 +0000
Message-ID: <58815.rc272875426@nixpkgs.nixlore.dev>
In-Reply-To: <58815.patch.eb09fd5a88a0@nixpkgs.nixlore.dev>
References: <58815@nixpkgs.nixlore.dev> <58815.patch.eb09fd5a88a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58815#discussion_r272875426
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -13,7 +13,7 @@ rec {
>    # directories, as well as backup files (*~).
>    cleanSourceFilter = name: type: let baseName = baseNameOf (toString name); in ! (
>      # Filter out Subversion and CVS directories.

nit: Mind also generalizing this comment?
