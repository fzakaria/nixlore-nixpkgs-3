From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrcalc: init at 1.2
Date: Sat, 14 Apr 2018 16:01:38 +0000
Message-ID: <38755.rc181556092@nixpkgs.nixlore.dev>
In-Reply-To: <38755.patch.cf079e7d85e1@nixpkgs.nixlore.dev>
References: <38755@nixpkgs.nixlore.dev> <38755.patch.cf079e7d85e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38755#discussion_r181556092
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/lrcalc/default.nix b/pkgs/applications/science/math/lrcalc/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.2";
> +  pname = "lrcalc";
> +  name = "${pname}-${version}";
> +
> +  src = fetchFromBitbucket {

Why not use `fetchurl` with http://sites.math.rutgers.edu/~asbuch/lrcalc/lrcalc-1.2.tar.gz?
