From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Remove jdk dependency on aarch32/64
Date: Sun, 11 Nov 2018 03:47:44 +0000
Message-ID: <50179.rc232473533@nixpkgs.nixlore.dev>
In-Reply-To: <50179.patch.b51018ed2ed1@nixpkgs.nixlore.dev>
References: <50179@nixpkgs.nixlore.dev> <50179.patch.b51018ed2ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50179#discussion_r232473533
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
> @@ -4,6 +4,7 @@
>  , curl, Cocoa, Foundation, libobjc, libcxx, tzdata
>  , withRecommendedPackages ? true
>  , enableStrictBarrier ? false
> +, javaSupport ? (!stdenv.hostPlatform.isAarch32 && !stdenv.hostPlatform.isAarch64)

I am okay with either way here, but some have objected in the past to using meta.available (#45727). I think there are also some cases where meta.available breaks for some unclear reason. I think the "correct" way to do this would be to use meta.platforms:

```
stdenv.lib.any (stdenv.lib.meta.platformMatch stdenv.hostPlatform) jdk.meta.platforms
```

But as I said I am okay with it as is.
