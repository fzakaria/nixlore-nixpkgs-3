From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgit: add SRI hash support
Date: Thu, 13 Feb 2020 07:47:48 +0000
Message-ID: <79987.rc378696321@nixpkgs.nixlore.dev>
In-Reply-To: <79987.patch.87086e2ea6b1@nixpkgs.nixlore.dev>
References: <79987@nixpkgs.nixlore.dev> <79987.patch.87086e2ea6b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79987#discussion_r378696321
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -46,18 +61,23 @@ in
> [...]
> -if md5 != "" then
> -  throw "fetchgit does not support md5 anymore, please use sha256"
> -else
> -stdenvNoCC.mkDerivation {
> +let
> +  hash_ =
> +    if hash != "" then { outputHashAlgo = null; outputHash = hash; }
> +    else if md5 != "" then throw "fetchgit does not support md5 anymore, please use sha256 or sha512"

or hash?
