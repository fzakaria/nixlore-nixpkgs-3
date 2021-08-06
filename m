From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Fri, 06 Aug 2021 21:24:31 +0000
Message-ID: <66415.rc684511180@nixpkgs.nixlore.dev>
In-Reply-To: <66415.rc684013760@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.rc684013760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r684511180
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blitz/default.nix b/pkgs/development/libraries/blitz/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +assert enableSerialization -> boost != null;
> +
> +let
> +  inherit (lib) optional optionals;
> +in
> +
> +stdenv.mkDerivation rec {

I have left some of this intact, since optional and optionals are both needed and boost is only required if serialization is enabled.
