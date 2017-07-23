From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] KDE PIM Applications
Date: Sun, 23 Jul 2017 07:18:08 +0000
Message-ID: <27224.rc128912230@nixpkgs.nixlore.dev>
In-Reply-To: <27224.patch.e6b42d7403cc@nixpkgs.nixlore.dev>
References: <27224@nixpkgs.nixlore.dev> <27224.patch.e6b42d7403cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27224#discussion_r128912230
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/grantleetheme/default.nix b/pkgs/applications/kde/grantleetheme/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +mkDerivation {
> +  name = "grantleetheme";
> +  meta = {
> +    license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
> +    maintainers = kdepimTeam;
> +  };
> +  output = [ "out" "dev" ];
> +  patches = copyPathsToStore (lib.readPathsFromFile ./. ./series);

A one-liner on why the patches are needed would be great.
