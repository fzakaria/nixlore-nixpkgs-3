From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signify: init at v24
Date: Wed, 24 Oct 2018 23:08:56 +0000
Message-ID: <48927.rc227989446@nixpkgs.nixlore.dev>
In-Reply-To: <48927.rc227869335@nixpkgs.nixlore.dev>
References: <48927@nixpkgs.nixlore.dev> <48927.rc227869335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48927#discussion_r227989446
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/signify/default.nix b/pkgs/tools/security/signify/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchurl, libbsd, pkgconfig }:
> +
> +stdenv.mkDerivation rec {
> +  name = "signify-${version}";
> +  version = "v24";

I'm not sure I follow. From the docs:
```
*builtins.parseDrvName s*

    Split the string s into a package name and version. The package name is everything up to but not including the first dash followed by a digit, and the version is everything following that dash. The result is returned in a set { name, version }. Thus, builtins.parseDrvName "nix-0.12pre12876" returns { name = "nix"; version = "0.12pre12876"; }.
```

Surely this means `v24` will be parsed out as the version?

Actually let me quickly test...
