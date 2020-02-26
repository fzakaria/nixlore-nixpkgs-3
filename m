From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update tensorflow (1.15.1) to work with glibc 2.3 and bazel_1
Date: Wed, 26 Feb 2020 11:40:57 +0000
Message-ID: <81035.rc384439867@nixpkgs.nixlore.dev>
In-Reply-To: <81035.patch.1dc0db8481a3@nixpkgs.nixlore.dev>
References: <81035@nixpkgs.nixlore.dev> <81035.patch.1dc0db8481a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81035#discussion_r384439867
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -1,11 +1,12 @@
> [...]
>  , cacert
>  , lib
> +, bazel
>  }:
>  
>  args@{
>    name
> +, bazelVersion ? bazel

I think `bazelVerson` gives the wrong hint (is it a string?). How about going with just `bazel`?

I've done the same change in https://github.com/NixOS/nixpkgs/pull/80953/commits/e5d8d31a3bb2c15e1e12a06db5e6911d0330221b

I like sticking to just `bazel` as that is the package name and is more intuitive for users already knowing the standard `.override { }` mechanism.
