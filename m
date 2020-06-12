From: "nspin" <nspin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: fix cross-compilation
Date: Fri, 12 Jun 2020 00:55:03 +0000
Message-ID: <68895.rc439151697@nixpkgs.nixlore.dev>
In-Reply-To: <68895.rc325406232@nixpkgs.nixlore.dev>
References: <68895@nixpkgs.nixlore.dev> <68895.rc325406232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68895#discussion_r439151697
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5298,7 +5298,7 @@ in
>    opentracing-cpp = callPackage ../development/libraries/opentracing-cpp { };
>  
>    openvswitch = callPackage ../os-specific/linux/openvswitch {
> -    openssl = openssl_1_0_2;
> +    openssl = __splicedPackages.openssl_1_0_2;

`openvswitch/default.nix` refers to `openssl` in both `.nativeBuildInputs` and `.buildInputs`. In the case of cross-compilation, `mkDerivation` accesses spliced attributes for elements of these lists. So, the `openssl` argument to `openvswitch/default.nix` must be spliced.

`callPackage` automatically uses spliced packages. However, the packages in scope in `top-level/all-packages.nix` are not spliced. So, to pass in a spliced `openssl_1_0_2`, we must explicitly refer to `__splicedPackages.openssl_1_0_2`.

This may not be the best solution to cross-compiling this particular package, but similar situations appear throughout Nixpkgs. I think it's worth considering how we should be handling them.
