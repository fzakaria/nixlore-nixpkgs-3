From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: fix cross-compilation
Date: Tue, 17 Sep 2019 22:05:20 +0000
Message-ID: <68895.rc325406232@nixpkgs.nixlore.dev>
In-Reply-To: <68895.patch.3d84b6f5ea83@nixpkgs.nixlore.dev>
References: <68895@nixpkgs.nixlore.dev> <68895.patch.3d84b6f5ea83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68895#discussion_r325406232
X-GitHub-Login: matthewbauer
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

/cc @ericson2314
