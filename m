From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-watcher: 0.5.0 -> 0.9.0
Date: Sat, 08 Dec 2018 10:12:06 +0000
Message-ID: <51723.rc240000368@nixpkgs.nixlore.dev>
In-Reply-To: <51723.patch.6c3013970469@nixpkgs.nixlore.dev>
References: <51723@nixpkgs.nixlore.dev> <51723.patch.6c3013970469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51723#discussion_r240000368
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bazel-watcher/default.nix b/pkgs/development/tools/bazel-watcher/default.nix
> @@ -54,7 +48,7 @@ buildBazelPackage rec {
>        sed -e '/^FILE:@go_sdk.*/d' -i $bazelOut/external/\@*.marker
>      '';
>  
> -    sha256 = "1iyjvibvlwg980p7nizr6x5v31dyp4a344f0xn839x393583k59d";
> +    sha256 = if stdenv.isDarwin then "1zlg8nay3ij0gnq3ip33cz4f33jhkb1y05n5y8w98hcnkmx3m1vs" else "11pimgaxfx0p003zdxjx9fc9whgxh7qmycihakki4hm2n9ys22fq";

https://github.com/bazelbuild/bazel-gazelle, one of the dependencies, now includes native binaries after adding it to the workspace, so the hashes will be different depending on the architecture.
