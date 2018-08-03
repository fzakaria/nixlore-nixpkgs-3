From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] elasticsearch: use 6.x as default version, remove unsupported releases
Date: Fri, 03 Aug 2018 09:32:54 +0000
Message-ID: <44389.rc207491993@nixpkgs.nixlore.dev>
In-Reply-To: <44389.rc207488465@nixpkgs.nixlore.dev>
References: <44389@nixpkgs.nixlore.dev> <44389.rc207488465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44389#discussion_r207491993
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2273,12 +2273,10 @@ with pkgs;
>    elk6Version = "6.3.2";
>  
>    elasticsearch = callPackage ../servers/search/elasticsearch { };
> -  elasticsearch2 = callPackage ../servers/search/elasticsearch/2.x.nix { };
> -  elasticsearch5 = callPackage ../servers/search/elasticsearch/5.x.nix { };
> -  elasticsearch6 = callPackage ../servers/search/elasticsearch/6.x.nix { };

We should also add an entry to the [release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-1809.xml#L95) warning that `elasticsearch` has been upgraded to version 6.

We should probably also mention that ~`elasticsearch`~ (EDIT: the ELK stack) now has an unfree license because it contains [X-pack](https://www.elastic.co/products/x-pack/open) but that you can use the free `elasticsearch-oss`, `kibana-oss` and `logstash-oss`  instead.
