From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratpoints: 2.1.3 -> 2.1.3.p4; add darwin support
Date: Tue, 14 Aug 2018 08:15:58 +0000
Message-ID: <45009.rc209863822@nixpkgs.nixlore.dev>
In-Reply-To: <45009.patch.47aa6abe96d2@nixpkgs.nixlore.dev>
References: <45009@nixpkgs.nixlore.dev> <45009.patch.47aa6abe96d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45009#discussion_r209863822
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/ratpoints/default.nix b/pkgs/applications/science/math/ratpoints/default.nix
> @@ -1,20 +1,34 @@
> [...]
>      sha256 = "0zhad84sfds7izyksbqjmwpfw4rvyqk63yzdjd3ysd32zss5bgf4";
>    };
> -  buildInputs = [gmp];
> -  makeFlags = "INSTALL_DIR=$(out)";
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://git.sagemath.org/sage.git/plain/build/pkgs/ratpoints/patches/sturm_and_rp_private.patch";

Can your refer to a specific commit? Otherwise an update of the patch will break the hash.
