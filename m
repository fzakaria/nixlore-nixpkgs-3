From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: re-enable GOCACHE
Date: Sun, 28 Oct 2018 13:54:36 +0000
Message-ID: <49346.rc228749518@nixpkgs.nixlore.dev>
In-Reply-To: <49346.patch.9bbfc6f6e2c7@nixpkgs.nixlore.dev>
References: <49346@nixpkgs.nixlore.dev> <49346.patch.9bbfc6f6e2c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49346#discussion_r228749518
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -193,9 +194,6 @@ go.stdenv.mkDerivation (
>      find $bin/bin -type f -exec ${removeExpr removeReferences} '{}' + || true
>    '';
>  
> -  # Disable go cache, which is not reused in nix anyway
> -  GOCACHE = "off";

This was also set in `nix-shell` which was not ideal.
