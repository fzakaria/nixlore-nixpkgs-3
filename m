From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] qt5: 5.10 -> 5.11
Date: Fri, 15 Jun 2018 01:58:31 +0000
Message-ID: <41095.rc195617682@nixpkgs.nixlore.dev>
In-Reply-To: <41095.patch.b785d4813e5d@nixpkgs.nixlore.dev>
References: <41095@nixpkgs.nixlore.dev> <41095.patch.b785d4813e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41095#discussion_r195617682
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11307,10 +11307,10 @@ with pkgs;
>  
>    libsForQt59 = lib.makeScope qt59.newScope mkLibsForQt5;
>  
> -  qt510 = recurseIntoAttrs (makeOverridable
> -    (import ../development/libraries/qt-5/5.10) {
> +  qt511 = recurseIntoAttrs (makeOverridable

If we remove each minor Qt version on each update, it doesn't seem there is much sense in keeping unstable attribute for that around.
