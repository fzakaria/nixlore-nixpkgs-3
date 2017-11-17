From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czmq: Fix build with gcc-7
Date: Fri, 17 Nov 2017 08:23:11 +0000
Message-ID: <31765.rc151625622@nixpkgs.nixlore.dev>
In-Reply-To: <31765.rc151616352@nixpkgs.nixlore.dev>
References: <31765@nixpkgs.nixlore.dev> <31765.rc151616352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31765#discussion_r151625622
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/czmq/4.x.nix b/pkgs/development/libraries/czmq/4.x.nix
> @@ -9,6 +9,13 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = https://patch-diff.githubusercontent.com/raw/zeromq/czmq/pull/1618.patch;
> +      sha256 = "1dssy7k0fni6djail8rz0lk8p777158jvrqhgn500i636gkxaxhp";
> +    })
> +  ];

No. Had to be backported.
The patch attached to `czmq3` is the same as `czmq4`, just backported to apply.
