From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost171: init at 1.71.0
Date: Thu, 22 Aug 2019 19:32:53 +0000
Message-ID: <67282.rc316850001@nixpkgs.nixlore.dev>
In-Reply-To: <67282.patch.b53840212774@nixpkgs.nixlore.dev>
References: <67282@nixpkgs.nixlore.dev> <67282.patch.b53840212774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67282#discussion_r316850001
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/1.71.nix b/pkgs/development/libraries/boost/1.71.nix
> @@ -0,0 +1,12 @@
> +{ stdenv, callPackage, fetchurl, fetchpatch, ... } @ args:
> +
> +callPackage ./generic.nix (args // rec {
> +  version = "1.71.0";
> +
> +  src = fetchurl {
> +    #url = "mirror://sourceforge/boost/boost_1_71_0.tar.bz2";
> +    url = "https://dl.bintray.com/boostorg/release/1.71.0/source/boost_1_71_0.tar.bz2";

maybe just use the `urls` attribute?
```suggestion
    urls = [ 
      "mirror://sourceforge/boost/boost_1_71_0.tar.bz2"
      "https://dl.bintray.com/boostorg/release/1.71.0/source/boost_1_71_0.tar.bz2"
    ];
```
