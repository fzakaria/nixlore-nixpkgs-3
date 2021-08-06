From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Fri, 06 Aug 2021 07:26:16 +0000
Message-ID: <66415.rc684009991@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.c5d61a5e93dc@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.c5d61a5e93dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r684009991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/deliantra/deliantra-maps.nix b/pkgs/games/deliantra/deliantra-maps.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, lib, fetchurl, deliantra-server }:
> +
> +stdenv.mkDerivation rec {
> +  name = "deliantra-maps-${version}";
> +  version = "3.1";
> +
> +  src = fetchurl {
> +    url = "http://dist.schmorp.de/deliantra/${name}.tar.xz";

```suggestion
  pname = "deliantra-maps";
  version = "3.1";

  src = fetchurl {
    url = "http://dist.schmorp.de/deliantra/deliantra-maps-${version}.tar.xz";
```
