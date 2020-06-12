From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: fix cross-compilation
Date: Fri, 12 Jun 2020 18:58:44 +0000
Message-ID: <68895.rc439592887@nixpkgs.nixlore.dev>
In-Reply-To: <68895.rc325406232@nixpkgs.nixlore.dev>
References: <68895@nixpkgs.nixlore.dev> <68895.rc325406232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68895#discussion_r439592887
X-GitHub-Login: Mic92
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

Ok. @Ericson2314 seems to prefer `buildPackages` though.
