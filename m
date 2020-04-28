From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide get rid of go 1.12
Date: Tue, 28 Apr 2020 02:59:21 +0000
Message-ID: <83253.rc416290176@nixpkgs.nixlore.dev>
In-Reply-To: <83253.patch.cdfab112657d@nixpkgs.nixlore.dev>
References: <83253@nixpkgs.nixlore.dev> <83253.patch.cdfab112657d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83253#discussion_r416290176
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -60,6 +60,8 @@ mapAliases ({
>    bittorrentSync14 = throw "bittorrentSync14 has been deprecated by resilio-sync."; # added 2019-06-03
>    bittorrentSync20 = throw "bittorrentSync20 has been deprecated by resilio-sync."; # added 2019-06-03
>    buildPerlPackage = perlPackages.buildPerlPackage; # added 2018-10-12
> +  buildGo112Package = throw "buildGo112Package has been removed"; # added 2020-04-26

shouldn't we also do `go_1_12`?
