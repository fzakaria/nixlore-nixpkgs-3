From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] Statically built Nix
Date: Mon, 25 Feb 2019 19:12:49 +0000
Message-ID: <56281.rc259975672@nixpkgs.nixlore.dev>
In-Reply-To: <56281.rc259975255@nixpkgs.nixlore.dev>
References: <56281@nixpkgs.nixlore.dev> <56281.rc259975255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56281#discussion_r259975672
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-c-common/default.nix b/pkgs/development/libraries/aws-c-common/default.nix
> @@ -13,6 +13,10 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  postPatch = stdenv.lib.optionalString stdenv.hostPlatform.isMusl ''
> +    sed -i "24ireturn()" cmake/AwsTestHarness.cmake

Yeah it’s super broken. BUILD_TESTING doesn’t work at least
