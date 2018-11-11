From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Remove jdk dependency on aarch32/64
Date: Sun, 11 Nov 2018 20:29:09 +0000
Message-ID: <50179.rc232503146@nixpkgs.nixlore.dev>
In-Reply-To: <50179.patch.b51018ed2ed1@nixpkgs.nixlore.dev>
References: <50179@nixpkgs.nixlore.dev> <50179.patch.b51018ed2ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50179#discussion_r232503146
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
> @@ -4,6 +4,7 @@
>  , curl, Cocoa, Foundation, libobjc, libcxx, tzdata
>  , withRecommendedPackages ? true
>  , enableStrictBarrier ? false
> +, javaSupport ? (!stdenv.hostPlatform.isAarch32 && !stdenv.hostPlatform.isAarch64)

Nixpkgs doesn't really seem to support optional dependencies. Having a javaSupport parameter works fine, but doesn't seem to be the norm. Indeed, having a similar parameter for every optional dependency would add a lot of complexity. That said, removing the repeated conditionals and replacing them with a named parameter is easier to understand and tells you why something is conditional.

I assume that once a version of OpenJDK is packaged for aarch32/64, we'll revert the R package to depend on jdk once more.
