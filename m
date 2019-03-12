From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tamsyn: init at 1.11
Date: Tue, 12 Mar 2019 14:09:35 +0000
Message-ID: <57482.rc264697053@nixpkgs.nixlore.dev>
In-Reply-To: <57482.patch.f61b46553398@nixpkgs.nixlore.dev>
References: <57482@nixpkgs.nixlore.dev> <57482.patch.f61b46553398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57482#discussion_r264697053
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/tamsyn/default.nix b/pkgs/data/fonts/tamsyn/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, fetchurl, mkfontdir, mkfontscale }:
> +
> +let
> +  version = "1.11"; 
> +in stdenv.mkDerivation rec {

```suggestion
in stdenv.mkDerivation {
```
If you are going to have version in the let block, you probably don't need a recursive attrset.
