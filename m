From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Remove jdk dependency on aarch32/64
Date: Mon, 12 Nov 2018 10:35:33 +0000
Message-ID: <50179.rc232605946@nixpkgs.nixlore.dev>
In-Reply-To: <50179.patch.b51018ed2ed1@nixpkgs.nixlore.dev>
References: <50179@nixpkgs.nixlore.dev> <50179.patch.b51018ed2ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50179#discussion_r232605946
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

> optionalString (jdk != null) "JAVA_HOME=${jdk}"

So having to replace "JAVA_HOME=${jdk}" with something like this effectively prevents you using override to drop optional dependencies unless it's been explicitly handled in the derivation.
