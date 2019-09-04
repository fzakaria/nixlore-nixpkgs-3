From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postman: 7.0.7 -> 7.6.0
Date: Wed, 04 Sep 2019 23:59:13 +0000
Message-ID: <67115.rc321025679@nixpkgs.nixlore.dev>
In-Reply-To: <67115.patch.e4c243d6a0cc@nixpkgs.nixlore.dev>
References: <67115@nixpkgs.nixlore.dev> <67115.patch.e4c243d6a0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67115#discussion_r321025679
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -1,20 +1,22 @@
> [...]
> +, libXcursor, libXdamage, libXrandr, libXcomposite, libXext, libXfixes
> +, libXrender, libXtst, libXScrnSaver
> +}:
>  
>  stdenv.mkDerivation rec {
> -  pname = "postman";
> -  version = "7.0.7";
> +  name = "postman-${version}";

coupled with the change to the fetchurl, you no longer need name
```suggestion
  pname = "postman";
```
