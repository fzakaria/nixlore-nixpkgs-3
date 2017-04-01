From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform: 0.9.1 -> 0.9.2
Date: Sat, 01 Apr 2017 11:30:44 +0000
Message-ID: <24505.rc109283402@nixpkgs.nixlore.dev>
In-Reply-To: <24505.rc109191347@nixpkgs.nixlore.dev>
References: <24505@nixpkgs.nixlore.dev> <24505.rc109191347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24505#discussion_r109283402
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -48,8 +49,21 @@ in rec {
> [...]
> -    version = "0.9.1";
> -    sha256 = "081p6dlvkg9mgaz49ichxzlk1ks0rxa7nvilaq8jj1gq3jvylqnh";
> +  terraform_0_9_2 = generic {
> +    version = "0.9.2";
> +    sha256 = "1yj5x1d10028fm3v3gjyjdn128ps0as345hr50y8x3vn86n70lxl";
> +
> +    patches = [
> +      (fetchurl {

I think @NeQuissimus is referring to this:
```
pkgs/top-level/all-packages.nix
154:  fetchpatch = callPackage ../build-support/fetchpatch { };
```
