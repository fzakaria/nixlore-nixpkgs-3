From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeipa: init at 4.4.3
Date: Mon, 06 Jul 2020 01:38:27 +0000
Message-ID: <22789.rc449946400@nixpkgs.nixlore.dev>
In-Reply-To: <22789.patch.f39db69d2099@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev> <22789.patch.f39db69d2099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789#discussion_r449946400
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nss/default.nix b/pkgs/development/python-modules/nss/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchurl, buildPythonPackage, nss, nspr, six }:
> +
> +let
> +  inherit (stdenv.lib) concatStringsSep replaceStrings;
> +in
> +buildPythonPackage rec {
> +  name = "nss-${version}";

```suggestion
  pname = "nss";
```
