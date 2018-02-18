From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] init: Pebble sdk at 4.5
Date: Sun, 18 Feb 2018 09:01:17 +0000
Message-ID: <35083.rc168944168@nixpkgs.nixlore.dev>
In-Reply-To: <35083.patch.42b1577435a5@nixpkgs.nixlore.dev>
References: <35083@nixpkgs.nixlore.dev> <35083.patch.42b1577435a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35083#discussion_r168944168
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18240,6 +18289,20 @@ EOF
>  
>    magic-wormhole = callPackage ../development/python-modules/magic-wormhole { };
>  
> +  wsgiref = buildPythonPackage rec {
> +    name = "wsgiref-0.1.2";

No `name`. Specify `pname` and `version` instead.
