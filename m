From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdrop: init at 2018-11-13
Date: Thu, 03 Jan 2019 03:21:02 +0000
Message-ID: <53215.rc244906770@nixpkgs.nixlore.dev>
In-Reply-To: <53215.patch.85827a26ed6c@nixpkgs.nixlore.dev>
References: <53215@nixpkgs.nixlore.dev> <53215.patch.85827a26ed6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53215#discussion_r244906770
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tdrop/default.nix b/pkgs/applications/misc/tdrop/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, lib, fetchFromGitHub, makeWrapper
> +, xwininfo, xdotool, xprop }:
> +
> +let
> +  version = "2019-01-02";
> +in
> +stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation rec {
```

This allows you to self reference so you can move `version` into the package description.
