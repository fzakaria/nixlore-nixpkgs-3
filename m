From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx-config-formatter: Init at 2016-06-16
Date: Fri, 27 Jan 2017 16:58:35 +0000
Message-ID: <22179.rc98244468@nixpkgs.nixlore.dev>
In-Reply-To: <22179.rc98231771@nixpkgs.nixlore.dev>
References: <22179@nixpkgs.nixlore.dev> <22179.rc98231771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22179#discussion_r98244468
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nginx-config-formatter/default.nix b/pkgs/tools/misc/nginx-config-formatter/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchFromGitHub, python3 }:
> +
> +stdenv.mkDerivation rec {
> +  version = "2016-06-16";
> +  name = "nginx-config-formatter-${version}";

If I understand correctly it will check the version if you installed the package using the package name (`nix-env -i xyz`) and not the attribute name (`nix-env -iA xyz`).

I'm not sure, though. I don't use the `nix-env -u` mechanism at all so I've never been bitten by this.

In any case I think it is best to change the package name now when very few will be affected. It'll be more painful over time.
