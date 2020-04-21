From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Tue, 21 Apr 2020 19:28:16 +0000
Message-ID: <66415.rc412432109@nixpkgs.nixlore.dev>
In-Reply-To: <66415.rc412332064@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.rc412332064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r412432109
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crossfire/default.nix b/pkgs/games/crossfire/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +let
> +  callPackage = pkgs.callPackage;
> +in rec {
> +  crossfire-client = callPackage ./crossfire-client.nix {
> +    version = "1.73.0"; rev = 20680;
> +    sha256 = "192y9nmskrx907h16p8rl4cvksnh5m0q8kz9cxw376sq7gam7g0y";
> +  };

How do you mean? Ditch the latest/stable separation? Enough has changed (with no official release) since 1.7.1 that I think it does make sense to have both available -- there are still 171 servers out there.
