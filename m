From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openarena: add community map pack
Date: Thu, 31 Dec 2020 20:25:11 +0000
Message-ID: <84868.rc550685862@nixpkgs.nixlore.dev>
In-Reply-To: <84868.rc412137933@nixpkgs.nixlore.dev>
References: <84868@nixpkgs.nixlore.dev> <84868.rc412137933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84868#discussion_r550685862
X-GitHub-Login: thiagokokada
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

You could have a `communityMaps ? true` as parameter and use `lib.optionalString communityMaps "unzip $communityMaps"` I think (would be a good idea to also make the `fetchurl` step optional), but maybe it would be better to convert the maps to another derivation and add a parameter `withMaps` like you said (then, you can use `propagatedBuildInputs = withMaps` to include the files from `withMaps` in the `openarena`).

Would be cleaner and more flexible that way.
