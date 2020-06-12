From: "nspin" <nspin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: fix cross-compilation
Date: Fri, 12 Jun 2020 20:07:21 +0000
Message-ID: <68895.rc439619922@nixpkgs.nixlore.dev>
In-Reply-To: <68895.rc325406232@nixpkgs.nixlore.dev>
References: <68895@nixpkgs.nixlore.dev> <68895.rc325406232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68895#discussion_r439619922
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

I agree with them. This case is a bit more complicated because `openvswitch` really takes two distinct `openssl` derivations as parameters, one for the build and one to link against, which are different in the case of cross compilation. They suggest what seems like the most sensible solution right now: https://github.com/NixOS/nixpkgs/pull/68900#discussion_r436745733. That is, to explicitly allow the overriding of both derivations separately.
