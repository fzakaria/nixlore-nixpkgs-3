From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs-sdk: init at 0.33.4
Date: Thu, 23 Aug 2018 20:58:48 +0000
Message-ID: <45320.rc212455171@nixpkgs.nixlore.dev>
In-Reply-To: <45320.patch.af2ad8f11070@nixpkgs.nixlore.dev>
References: <45320@nixpkgs.nixlore.dev> <45320.patch.af2ad8f11070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45320#discussion_r212455171
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
> @@ -32,11 +33,16 @@ in stdenv.mkDerivation rec {
>    name = "nwjs-${version}";
>    version = "0.32.1";
>  
> -  src = fetchurl {
> +  src = if sdk then fetchurl {
>      url = "https://dl.nwjs.io/v${version}/nwjs-v${version}-linux-${bits}.tar.gz";

Now `sdk=true` downloads the normal version and `sdk=false` the sdk version. You sure? :smile:
