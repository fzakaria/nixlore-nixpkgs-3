From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Fri, 06 Aug 2021 07:29:15 +0000
Message-ID: <66415.rc684012404@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.5e65827139f1@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.5e65827139f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r684012404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crossfire/crossfire-maps.nix b/pkgs/games/crossfire/crossfire-maps.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, lib, fetchsvn,
> +  version, rev, sha256 }:
> +
> +stdenv.mkDerivation rec {
> +  version = "r${toString rev}";
> +  name = "crossfire-maps-${version}";

```suggestion
  pname = "crossfire-maps";
  version = "r${rev}";
```
