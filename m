From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openarena: add community map pack
Date: Sun, 19 Apr 2020 14:47:29 +0000
Message-ID: <84868.rc410921382@nixpkgs.nixlore.dev>
In-Reply-To: <84868.patch.8d7d936affaf@nixpkgs.nixlore.dev>
References: <84868@nixpkgs.nixlore.dev> <84868.patch.8d7d936affaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84868#discussion_r410921382
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openarena/default.nix b/pkgs/games/openarena/default.nix
> @@ -10,6 +10,13 @@ stdenv.mkDerivation {
>      sha256 = "0jmc1cmdz1rcvqc9ilzib1kilpwap6v0d331l6q53wsibdzsz3ss";
>    };
>  
> +  # https://openarena.fandom.com/wiki/OACMP/Volume_1
> +  communityMaps = fetchurl {
> +    name = "oacmp-volume1-v3.zip";
> +    urls = ["https://archive.org/download/openarena/oacmp-volume1-v3.zip"];

The download links from https://openarena.fandom.com/wiki/OACMP/Volume_1 are not stable, so I have uploaded this zip to archive.org.

To confirm I've not modified the zip from its original source, please could somebody download the original zip from https://openarena.fandom.com/wiki/OACMP/Volume_1 and confirm that the sha256 matches the sha256 in the PR.
