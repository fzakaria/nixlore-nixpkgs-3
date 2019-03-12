From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hopper: init at 4.5.7
Date: Tue, 12 Mar 2019 03:56:25 +0000
Message-ID: <57474.rc264513556@nixpkgs.nixlore.dev>
In-Reply-To: <57474.patch.bea34e7fe4bb@nixpkgs.nixlore.dev>
References: <57474@nixpkgs.nixlore.dev> <57474.patch.bea34e7fe4bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57474#discussion_r264513556
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, fetchurl, pkgs, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  name    = "hopper-${version}";
> +  version = "4.5.7";
> +  rev = "v4";

When the major version changes, this will be one less thing to update:
```suggestion
  rev = "v{lib.versions.major version}";
```
