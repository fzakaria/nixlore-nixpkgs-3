From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openarena: add community map pack
Date: Wed, 25 Nov 2020 23:46:46 +0000
Message-ID: <84868.rc530696892@nixpkgs.nixlore.dev>
In-Reply-To: <84868.rc412137933@nixpkgs.nixlore.dev>
References: <84868@nixpkgs.nixlore.dev> <84868.rc412137933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84868#discussion_r530696892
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

I don't know how to make it optional. `openarena.withMaps [ communityMaps ]` would be a nice pattern for this?
