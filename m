From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gettext: refactor and split in multiple packages
Date: Wed, 05 Feb 2020 22:20:35 +0000
Message-ID: <79171.rc375540849@nixpkgs.nixlore.dev>
In-Reply-To: <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
References: <79171@nixpkgs.nixlore.dev> <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79171#discussion_r375540849
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext-runtime/default.nix b/pkgs/development/libraries/gettext-runtime/default.nix
> @@ -1,22 +1,18 @@
> [...]
> -  version = "0.20.1";
> +let common = import ../gettext/common.nix { inherit fetchurl; };
> +in stdenv.mkDerivation rec {
> +  pname = "gettext-runtime";
> +  version = common.version;
> +  src = common.src;
> +
> +  sourceRoot = "${common.pname}-${common.version}/${pname}/";

```suggestion
  sourceRoot = "${common.src.name}/${pname}/";
```
