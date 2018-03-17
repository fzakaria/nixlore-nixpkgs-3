From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: Add Rtree library
Date: Sat, 17 Mar 2018 11:18:43 +0000
Message-ID: <36760.rc175255320@nixpkgs.nixlore.dev>
In-Reply-To: <36760.rc175254627@nixpkgs.nixlore.dev>
References: <36760@nixpkgs.nixlore.dev> <36760.rc175254627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36760#discussion_r175255320
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Rtree/default.nix b/pkgs/development/python-modules/Rtree/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    inherit pname version;
> +    sha256 = null;
> +  };
> +  doCheck = false; # appears to be broken
> +  propagatedBuildInputs = [ libspatialindex ];
> +  patchPhase = ''
> +    substituteInPlace rtree/core.py --replace \
> +      "find_library('spatialindex_c')" "'${libspatialindex}/lib/libspatialindex_c.so.4'"

Also please use `${stdenv.hostPlatform.extensions.sharedLibrary}`
